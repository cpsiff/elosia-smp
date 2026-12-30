// Use only on a stopped disposable 1.21.5 Elosia copy. Never overwrite an existing file.
import fs from 'node:fs'
import z from 'node:zlib'
const [, ,source,destination]=process.argv
let data=z.gunzipSync(fs.readFileSync(source))
function str(s){return Buffer.concat([Buffer.from([0,s.length]),Buffer.from(s)])}
for(const [name,value] of Object.entries({PlayerInvulnerability:'false',DoBlockGravity:'true',DoTrampleFarmland:'true',DoBlockDrops:'true'})){
 const tag=Buffer.concat([Buffer.from([8]),str('axiom'+name),str(value)])
 const i=data.indexOf(tag)
 if(i<0||i!==data.lastIndexOf(tag))throw Error('Unrecognized Axiom tag: '+name)
 data=Buffer.concat([data.subarray(0,i),data.subarray(i+tag.length)])
}
fs.writeFileSync(destination,z.gzipSync(data),{flag:'wx'})
