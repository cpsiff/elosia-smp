/** Read-only Java Anvil audit. Run with Node 22+ and a world folder. */
import fs from 'node:fs'
import zlib from 'node:zlib'
import path from 'node:path'
const root=process.argv[2]
function parse(b){
 let p=0
 const take=n=>{const i=p;p+=n;if(n<0||p>b.length)throw Error('bad NBT length');return i}
 const byte=()=>b[take(1)], int=()=>b.readInt32BE(take(4))
 function str(){let n=b.readUInt16BE(take(2));return b.toString('utf8',take(n),p)}
 function tag(t){
  switch(t){
   case 1:return byte()
   case 2:return b.readInt16BE(take(2))
   case 3:return int()
   case 4:return b.readBigInt64BE(take(8))
   case 5:take(4);break
   case 6:take(8);break
   case 7:take(int());break
   case 8:return str()
   case 9:{let type=byte(),n=int(),a=[];for(let i=0;i<n;i++)a.push(tag(type));return a}
   case 10:{let obj=Object.create(null),type;while(type=byte()){let key=str();obj[key]=tag(type)}return obj}
   case 11:take(int()*4);break
   case 12:{let n=int()*8;return b.subarray(take(n),p)}
   default:throw Error('unknown tag '+t)
  }
 }
 const t=byte();str();return tag(t)
}
const d=parse(zlib.gunzipSync(fs.readFileSync(path.join(root,'level.dat')))).Data
console.log({version:d.Version?.Name,spawn:[d.SpawnX,d.SpawnZ],game:d.GameType,packs:d.DataPacks?.Enabled})
let chunks=0,starts=0,frames=new Map(),regions=0,versions=new Set()
const folder=path.join(root,'region')
for(const file of fs.readdirSync(folder).filter(x=>/^r\.-?\d+\.-?\d+\.mca$/.test(x))){
 const r=fs.readFileSync(path.join(folder,file));regions++
 for(let i=0;i<4096;i+=4){
  const offset=r.readUIntBE(i,3)*4096;if(!offset)continue
  const end=offset+4+r.readUInt32BE(offset)
  if(r[offset+4]!==2||end>r.length)throw Error('Unexpected region data '+file)
  const b=zlib.inflateSync(r.subarray(offset+5,end));chunks++
  let v=b.indexOf('DataVersion');if(v>=0)versions.add(b.readInt32BE(v+11))
  if(!b.includes('stronghold')&&!b.includes('end_portal_frame'))continue
  const c=parse(b)
  if(c.structures?.starts?.['minecraft:stronghold']?.id==='minecraft:stronghold')starts++
  for(const s of c.sections){
   const {palette:a,data}=s.block_states??{}
   if(!a?.some(x=>x.Name==='minecraft:end_portal_frame'))continue
   const bits=Math.max(4,Math.ceil(Math.log2(a.length))),per=Math.floor(64/bits)
   for(let k=0;k<4096;k++){
    let idx=data?Number(data.readBigUInt64BE(Math.floor(k/per)*8)>>BigInt(k%per*bits)&BigInt(2**bits-1)):0
    if(a[idx].Name==='minecraft:end_portal_frame')frames.set([16*c.xPos+k%16,16*s.Y+(k>>8),16*c.zPos+((k>>4)%16)].join(),a[idx].Properties.facing)
   }
  }
 }
}
const portals=[]
for(const [key,f] of frames){
 if(f!=='south')continue
 const [x,y,z]=key.split(',').map(Number)
 if([0,1,2].every(i=>frames.get([x+i,y,z].join())==='south'&&frames.get([x+i,y,z+4].join())==='north'&&frames.get([x-1,y,z+1+i].join())==='east'&&frames.get([x+3,y,z+1+i].join())==='west'))portals.push([x+1,y,z+2])
}
console.log({regions,chunks,versions:[...versions],starts,frames:frames.size,rings:portals.length})

if(process.argv[3]){
 if(portals.length!==3||starts!==0||d.Version.Name!=='1.21.5')throw Error('Unexpected Elosia revision')
 fs.writeFileSync(process.argv[3],portals.map(p=>p.join(' ')).join('\n')+'\n',{flag:'wx'})
}
