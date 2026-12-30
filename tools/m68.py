"""Small two-pass assembler for this project's MC68000 subset. No host tools."""
import ast
import re

COND = 'ra sr hi ls cc cs ne eq vc vs pl mi ge lt gt le'.split()
SIZE = {'b':0, 'w':1, 'l':2}

def compile68(source, base=0, symbols=None, *, short_branches=False):
    """Shorten eligible branches within a single segment."""
    if short_branches:
        return relax_branches(source,base,symbols)
    labels = dict(symbols or {})
    lines = [(i, s.partition(';')[0].strip()) for i, s in enumerate(source.splitlines(), 1)]
    for final in [False, True]:
        out = bytearray()
        def num(s):
            def value(t):
                if isinstance(t, ast.Constant) and type(t.value) is int:
                    return t.value
                if isinstance(t, ast.Name):
                    return labels[t.id] if final else labels.get(t.id, 0)
                if isinstance(t, ast.UnaryOp) and isinstance(t.op,ast.USub):
                    return -value(t.operand)
                if isinstance(t, ast.BinOp):
                    l, r = value(t.left), value(t.right)
                    if isinstance(t.op, ast.Add): return l + r
                    if isinstance(t.op, ast.Sub): return l - r
                    if isinstance(t.op, ast.Mult): return l * r
                raise ValueError(s)
            return value(ast.parse(s.strip().replace('$','0x'),mode='eval').body)
        def pack(n, width=2):
            if final and not -(1 << (8*width-1)) <= n < (1 << (8*width)):
                raise ValueError('overflow %d' % n)
            return (n & ((1 << (8*width))-1)).to_bytes(width,'big')
        def relative(dest):
            val = num(dest) - (base + len(out))
            if final and not (-32768 <= val <= 32767 and val%2 == 0):
                raise ValueError('invalid branch distance')
            return pack(val)
        def ea(s):
            for pattern,code in [(r'd([0-7])',0),(r'a([0-7])',8),(r'\(a([0-7])\)',16),
                                 (r'\(a([0-7])\)\+',24),(r'-\(a([0-7])\)',32)]:
                m = re.fullmatch(pattern,s)
                if m: return code+int(m[1]), b''
            m = re.fullmatch(r'\(a([0-7]),d([0-7])\.w\)',s)
            if m:return 48+int(m[1]),pack(int(m[2])<<12)
            m = re.fullmatch(r'(.+)\(a([0-7])\)',s)
            if m: return 40+int(m[2]),pack(num(m[1]))
            if s.startswith('#'):
                x = num(s[1:])
                if z == 0: pack(x,1)
                return 60,pack(x,4 if z==2 else 2)
            return 57,pack(num(s),4)
        def reg(s,kind='d'):
            if not re.fullmatch(kind+'[0-7]',s): raise ValueError(s)
            return int(s[1])
        def word(n):
            out.extend(pack(n))
        def sym(name,n):
            if final:
                if n != labels[name]: raise ValueError('moved symbol')
            else:
                if name in labels: raise ValueError('duplicate label')
                labels[name]=n
        for line_no,line in lines:
            try:
                if not line: continue
                if ':' in line:
                    name,_,line = line.partition(':')
                    sym(name.strip(),base+len(out))
                    line=line.strip()
                    if not line: continue
                if '=' in line:
                    name,v=line.split('=')
                    sym(name.strip(),num(v))
                    continue
                inst,_,rest=line.partition(' ')
                op,_,suf=inst.partition('.')
                z=SIZE['b' if suf=='s' else suf or 'w']
                args=[s.strip() for s in re.split(r',(?=[^)]*(?:\(|$))',rest)]
                a=args[0]
                b=args[-1]
                if op=='org':
                    size=num(a)-base-len(out)
                    if size < 0: raise ValueError('overlap')
                    out.extend(bytes(size))
                elif op=='dc':
                    for expr in args: out.extend(pack(num(expr),[1,2,4][z]))
                elif op in ['rts','rte','nop','stop']:
                    word(dict(rts=0x4e75,rte=0x4e73,nop=0x4e71,stop=0x4e72)[op])
                    if op=='stop': word(num(a[1:]))
                elif op=='move' and b=='sr':
                    word(0x46fc);word(num(a[1:]))
                elif op=='move':
                    src,ext=ea(a);dst,ext2=ea(b)
                    if dst==60 or (z==0 and 8<=dst<16): raise ValueError(b)
                    word(([1,3,2][z]<<12)|((dst&7)<<9)|((dst&56)<<3)|src)
                    out.extend(ext+ext2)
                elif op=='moveq':
                    v=num(a[1:])
                    if not -128<=v<128:raise ValueError(v)
                    word(0x7000|(reg(b)<<9)|(v&255))
                elif op in ('jmp','jsr','lea'):
                    src,ext=ea(a)
                    word((0x41c0|(reg(b,'a')<<9) if op=='lea' else 0x4ec0 if op=='jmp' else 0x4e80)|src)
                    out.extend(ext)
                elif op in ('addq','subq'):
                    v=num(a[1:])
                    if not 1<=v<=8:raise ValueError(v)
                    dst,ext=ea(b)
                    word(0x5000|((v&7)<<9)|((op=='subq')<<8)|(z<<6)|dst)
                    out.extend(ext)
                elif op in ('ori','andi','subi','addi','eori','cmpi'):
                    src,imm=ea(a);dst,ext=ea(b)
                    if src!=60:raise ValueError(a)
                    word((['ori','andi','subi','addi',None,'eori','cmpi'].index(op)<<9)|(z<<6)|dst)
                    out.extend(imm+ext)
                elif op in ('clr','tst','not','neg'):
                    dst,ext=ea(a)
                    word(dict(clr=0x4200,tst=0x4a00,neg=0x4400,**{'not':0x4600})[op]|(z<<6)|dst)
                    out.extend(ext)
                elif op=='btst' and a.startswith('d'):
                    dst,ext=ea(b)
                    word(0x0100|(reg(a)<<9)|dst)
                    out.extend(ext)
                elif op in ('btst','bset','bclr'):
                    dst,ext=ea(b)
                    word(dict(btst=0x0800,bclr=0x0880,bset=0x08c0)[op]|dst)
                    word(num(a[1:]));out.extend(ext)
                elif op in ('lsl','lsr','rol','ror'):
                    v=num(a[1:])
                    if not 1<=v<=8: raise ValueError(v)
                    word(0xe008|((v&7)<<9)|((op[-1]=='l')<<8)|(z<<6)|((op[0]=='r')<<4)|reg(b))
                elif op=='addx':
                    word(0xd100|(reg(b)<<9)|(z<<6)|reg(a))
                elif op in ('cmp','add','sub','and','or'):
                    src,ext=ea(a)
                    word(({'cmp':11,'add':13,'sub':9,'and':12,'or':8}[op]<<12)|(reg(b)<<9)|(z<<6)|src)
                    out.extend(ext)
                elif op=='adda':
                    src,ext=ea(a)
                    if z!=1: raise ValueError('adda.w required')
                    word(0xd0c0|(reg(b,'a')<<9)|src)
                    out.extend(ext)
                elif op in ('divu','mulu','muls'):
                    src,ext=ea(a)
                    word({'divu':0x80c0,'mulu':0xc0c0,'muls':0xc1c0}[op]|(reg(b)<<9)|src)
                    out.extend(ext)
                elif op=='swap':
                    word(0x4840|reg(a))
                elif op=='eor':
                    dst,ext=ea(b)
                    word(0xb100|(reg(a)<<9)|(z<<6)|dst)
                    out.extend(ext)
                elif op=='dbra':
                    word(0x51c8|reg(a));out.extend(relative(b))
                elif op[0]=='b' and op[1:] in COND:
                    cod=0x6000|(COND.index(op[1:])<<8)
                    if suf=='s':
                        val=num(a)-(base+len(out)+2)
                        if final and (not -128<=val<=126 or val==0 or val%2):raise ValueError('invalid byte branch')
                        word(cod|(val&255))
                    else:
                        word(cod);out.extend(relative(a))
                else:raise ValueError(inst)
            except Exception as err:
                raise ValueError(f'line {line_no} at {base+len(out):06x}: {line} [{err}]') from err
    return bytes(out),labels

def relax_branches(source,base,symbols):
    # Start with long branches. Shortening a local branch can only bring
    # other targets in the same segment closer.
    lines=source.splitlines()
    points={};candidates={};probe=[];section=0
    enabled=True
    for i,raw in enumerate(lines):
        if raw.strip()=='; @timing fixed':enabled=False
        if raw.strip()=='; @timing relax':enabled=True
        s=raw.partition(';')[0].strip()
        if s.startswith('org '):section+=1
        if ':' in s:points[s.partition(':')[0].strip()]=section
        match=re.fullmatch(r'b([a-z][a-z])\s+([A-Za-z_]\w*)',s)
        if enabled and match and match[1] in COND:
            candidates[i]=(section,match[2])
            probe.append('branch_distance_'+str(i)+':')
        probe.append(raw)
    _,positions=compile68('\n'.join(probe),base,symbols)
    for i,(block,target) in candidates.items():
        if points.get(target)!=block:continue
        d=positions[target]-(positions['branch_distance_'+str(i)]+2)
        if -128<=d<0 or 4<=d<=128:
            lines[i]=re.sub(r'\bb([a-z][a-z])\s+',r'b\1.s ',lines[i],count=1)
    return compile68('\n'.join(lines),base,symbols)
