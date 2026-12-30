"""Two-pass assembler for the subset of Z80 instructions used by the M1 driver."""
import ast
import re

REG='b c d e h l (hl) a'.split()
PAIRS='bc de hl sp'.split()
COND='nz z nc c po pe p m'.split()
SIMPLE={'nop':0,'di':0xf3,'ei':0xfb,'ret':0xc9,'retn':0xed45,
        'reti':0xed4d,'ldir':0xedb0,'ex de,hl':0xeb,'rlca':7,'rrca':15,
        'cpl':0x2f,'scf':0x37,'halt':0x76}
ALU={'add':0,'adc':1,'sub':2,'sbc':3,'and':4,'xor':5,'or':6,'cp':7}

def assembler(source,defs=None):
    labels=dict(defs or {})
    for final in [False,True]:
        out=bytearray()
        def val(s):
            def evaluate(t):
                if isinstance(t,ast.Name):return labels[t.id] if final else labels.get(t.id,0)
                if isinstance(t,ast.Constant) and type(t.value)==int:return t.value
                if isinstance(t,ast.UnaryOp) and isinstance(t.op,ast.USub):return -evaluate(t.operand)
                if isinstance(t,ast.BinOp):
                    a,b=evaluate(t.left),evaluate(t.right)
                    if isinstance(t.op,ast.Add):return a+b
                    if isinstance(t.op,ast.Sub):return a-b
                    if isinstance(t.op,ast.Mult):return a*b
                raise ValueError(s)
            return evaluate(ast.parse(s,mode='eval').body)
        def byte(v):
            if final and not -128<=v<=255:raise ValueError(v)
            out.append(v&255)
        def word(v):
            if final and not 0<=v<=65535:raise ValueError(v)
            out.extend((v&65535).to_bytes(2,'little'))
        def define(name,addr):
            if final:
                if labels[name]!=addr:raise ValueError('Moved symbol '+name)
            else:
                if name in labels:raise ValueError('Duplicate label '+name)
                labels[name]=addr
        for num,raw in enumerate(source.splitlines(),1):
            line=raw.partition(';')[0].strip().lower()
            if not line:continue
            try:
                if ':' in line:
                    name,line=line.split(':',1)
                    define(name.strip(),len(out))
                    line=line.strip()
                    if not line:continue
                if '=' in line:
                    name,s=line.split('=')
                    define(name.strip(),val(s.strip()))
                    continue
                op,_,tail=line.partition(' ')
                args=[s.strip()for s in tail.split(',')]
                a,b=args[0],args[-1]
                if line in SIMPLE:
                    v=SIMPLE[line]
                    if v>=256:byte(v>>8)
                    byte(v&255)
                elif op=='org':
                    if val(a)<len(out):raise ValueError('Address overlap')
                    out.extend(bytes(val(a)-len(out)))
                elif op in ['db','dw']:
                    for s in args:(byte if op=='db' else word)(val(s))
                elif op in ('jp','call','ret','jr','djnz'):
                    cond=len(args)>1 or op=='ret'
                    if op in ('jr','djnz'):
                        if cond and a not in COND[:4]:raise ValueError(a)
                        byte(0x10 if op=='djnz' else 0x20+8*COND.index(a) if cond else 0x18)
                        diff=val(b)-len(out)-1
                        if final and not -128<=diff<128:raise ValueError(diff)
                        byte(diff)
                    elif op=='ret':byte(0xc0+8*COND.index(a))
                    else:
                        byte((0xc2 if op=='jp' else 0xc4)+8*COND.index(a) if cond else 0xc3 if op=='jp' else 0xcd)
                        word(val(b))
                elif op in ('push','pop'):
                    byte((0xc5 if op=='push' else 0xc1)+16*['bc','de','hl','af'].index(a))
                elif op in ('in','out'):
                    x=b if op=='in' else a
                    if not (x.startswith('(') and x.endswith(')') and (a if op=='in' else b)=='a'):raise ValueError(x)
                    byte(0xdb if op=='in' else 0xd3);byte(val(x[1:-1]))
                elif op=='ld':
                    if a in REG and b in REG and (a,b)!=('(hl)','(hl)'):
                        byte(0x40+8*REG.index(a)+REG.index(b))
                    elif (a,b) in [('a','(de)'),('(de)','a'),('a','(bc)'),('(bc)','a')]:
                        byte((0x10 if 'de' in a+b else 0)+(10 if a=='a' else 2))
                    elif a.startswith('(') and a!='(hl)':
                        byte({'a':0x32,'hl':0x22}[b]);word(val(a[1:-1]))
                    elif b.startswith('(') and b.endswith(')'):
                        byte({'a':0x3a,'hl':0x2a}[a]);word(val(b[1:-1]))
                    elif a in PAIRS:byte(1+16*PAIRS.index(a));word(val(b))
                    else:byte(6+8*REG.index(a));byte(val(b))
                elif op in ('inc','dec'):
                    if a in PAIRS:byte((3 if op=='inc' else 11)+16*PAIRS.index(a))
                    else:byte((4 if op=='inc' else 5)+8*REG.index(a))
                elif op=='add' and a=='hl':byte(9+16*PAIRS.index(b))
                elif op in ALU:
                    if b in REG:byte(0x80+8*ALU[op]+REG.index(b))
                    else:byte(0xc6+8*ALU[op]);byte(val(b))
                elif op=='bit':byte(0xcb);byte(0x40+8*val(a)+REG.index(b))
                else:raise ValueError(op)
            except Exception as exc:raise ValueError(f'Z80 line {num} ({line})')from exc
    return bytes(out),labels
