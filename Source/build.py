#!/usr/bin/env python3
"""Reproducible research build, no copyrighted ROM material bundled."""
import sys,hashlib,zlib,re,zipfile,struct
from pathlib import Path
# Explicit subset of official NMOS 6502 opcodes, no auto relaxation.
OPS={
'lda':{'imm':0xa9,'zp':0xa5,'abs':0xad,'zpx':0xb5,'absx':0xbd,'absy':0xb9},
'sta':{'zp':0x85,'abs':0x8d,'zpx':0x95,'absx':0x9d,'absy':0x99},
'ldx':{'imm':0xa2,'zp':0xa6,'abs':0xae},'ldy':{'imm':0xa0,'zp':0xa4,'abs':0xac},
'stx':{'zp':0x86,'abs':0x8e},'inc':{'zp':0xe6,'zpx':0xf6,'abs':0xee},'dec':{'zpx':0xd6},
'cmp':{'imm':0xc9,'zp':0xc5,'abs':0xcd,'absy':0xd9},'cpx':{'imm':0xe0},'and':{'imm':0x29},
'ora':{'zp':0x05,'abs':0x0d},'adc':{'imm':0x69,'zp':0x65},'sbc':{'imm':0xe9},
'jmp':{'abs':0x4c},'jsr':{'abs':0x20},'rts':{'imp':0x60},'pha':{'imp':0x48},'pla':{'imp':0x68},
'clc':{'imp':0x18},'sec':{'imp':0x38},'asl':{'acc':0x0a},'txa':{'imp':0x8a},'tax':{'imp':0xaa},'tay':{'imp':0xa8},
'dey':{'imp':0x88},'dex':{'imp':0xca},'inx':{'imp':0xe8},'iny':{'imp':0xc8},'bpl':{'rel':0x10},'bmi':{'rel':0x30},
'beq':{'rel':0xf0},'bne':{'rel':0xd0},'bcc':{'rel':0x90},'bcs':{'rel':0xb0}}
def assemble(src):
 labels={}; rows=[]; pc=None; start=None
 for raw in src.splitlines():
  line=raw.split(';')[0].strip()
  if not line: continue
  if line.startswith('.org'):
   pc=int(line.split('$')[1],16); start=pc; continue
  if line.endswith(':'): labels[line[:-1]]=pc; continue
  if line.startswith('.byte'):
   vals=[int(v.strip().replace('$','0x'),0) for v in line[5:].split(',')]; rows.append((pc,vals,None,None));pc+=len(vals);continue
  parts=line.split(None,1); op=parts[0]; arg=parts[1] if len(parts)>1 else ''
  if 'rel' in OPS[op]: mode='rel'; val=arg
  elif not arg: mode='imp'; val=None
  elif arg=='a':mode='acc';val=None
  elif arg.startswith('#'):mode='imm';val=int(arg[2:],16)
  elif arg.startswith('$'):
   a,*s=arg[1:].split(',');val=int(a,16);mode=('zp' if val<256 and len(a)<=2 and op not in ('jmp','jsr') else 'abs')+(s[0] if s else '')
  else:mode='absx' if arg.endswith(',x') else 'abs';val=arg.split(',')[0]
  code=OPS[op][mode]; size={'imp':1,'acc':1,'rel':2,'imm':2,'zp':2,'zpx':2,'abs':3,'absx':3,'absy':3}[mode]
  rows.append((pc,[code],mode,val));pc+=size
 out=bytearray()
 for addr,b,mode,val in rows:
  out.extend(b)
  if isinstance(val,str): val=labels[val]
  if mode=='rel':
   d=val-(addr+2)
   if not -128<=d<=127: raise ValueError(f'branch out of range {addr:04x}: {d}')
   out.append(d&255)
  elif mode in ('imm','zp','zpx'):out.append(val)
  elif mode in ('abs','absx','absy'):out.extend(struct.pack('<H',val))
 return start,bytes(out),labels

def build(rom):
 assert hashlib.sha256(rom).hexdigest()=='079f648d669966357fe4414a986573eacd7ecadf5c4f289c288427b8c5f491f1','unsupported baseline'
 prg=bytearray(rom[16:16+0x20000]); chr=rom[16+0x20000:]
 # Fixed bank hook replaces controller read; native frame update remains untouched.
 def patch(a,old,new):
  o=0x1c000+a-0xc000
  assert prg[o:o+len(old)]==old,(hex(a),prg[o:o+len(old)].hex())
  assert len(old)==len(new)
  prg[o:o+len(old)]=new
 patch(0xc09b,bytes.fromhex('20 43 cc'),bytes.fromhex('20 00 aa'))
 start,code,labels=assemble(Path(__file__).with_name('switch.asm').read_text())
 assert start==0xaa00 and len(code)<=512
 # Preserve crown guardian progression even when Quick Swap auto-equips a crown.
 patch(0xd627,bytes.fromhex('a6 6e ca'),bytes([0x20])+struct.pack('<H',labels['crown_boss_index']))
 # The original metatile pages $0A/$0B are unreferenced by the 72 room records.
 pages={prg[b*8192+r*1024+0x300] for b in range(9) for r in range(8)}
 assert not pages.intersection({10,11}),pages
 cave=9*8192+0xa00
 prg[cave:cave+len(code)]=code
 return rom[:16]+prg+chr,labels,len(code)

def ips(source,target):
 # Standard IPS with runs of differences; explicit final size via EOF extension.
 out=bytearray(b'PATCH');i=0
 while i<len(target):
  if i<len(source) and source[i]==target[i]:i+=1;continue
  start=i
  while i<len(target) and (i>=len(source) or source[i]!=target[i]) and i-start<65535:i+=1
  # Offset 'EOF' is not reachable at this size.
  out+=start.to_bytes(3,'big')+(i-start).to_bytes(2,'big')+target[start:i]
 return bytes(out+b'EOF'+len(target).to_bytes(3,'big'))
if __name__=='__main__':
 path=Path(sys.argv[1]); raw=path.read_bytes()
 if path.suffix.lower()=='.zip':
  with zipfile.ZipFile(path) as z:raw=z.read(next(n for n in z.namelist() if n.lower().endswith('.nes')))
 patched,labels,n=build(raw)
 dest=Path(sys.argv[2]);dest.mkdir(parents=True,exist_ok=True)
 (dest/'prototype.nes').write_bytes(patched)
 (dest/'Legacy_of_the_Wizard_Quick_Swap_v1.0.ips').write_bytes(ips(raw,patched))
 print('Code bytes:',n,'labels:',labels,'patched CRC32:',f'{zlib.crc32(patched):08X}')
