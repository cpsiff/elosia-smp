import net from 'node:net'
const host = process.argv[2] ?? '130.51.23.69'
const port = 25565
function vi(n) {
 const out=[]
 do { let b=n&127; n>>>=7; out.push(n?b|128:b) } while(n)
 return Buffer.from(out)
}
const address=Buffer.from(host)
const handshake=Buffer.concat([vi(0),vi(770),vi(address.length),address,Buffer.from([port>>8,port&255,1])])
const socket=net.createConnection({host,port},()=>socket.write(Buffer.concat([vi(handshake.length),handshake,Buffer.from([1,0])])))
socket.setTimeout(10000,()=>socket.destroy(Error('Status timeout')))
let data=Buffer.alloc(0)
socket.on('data',chunk=>{
 data=Buffer.concat([data,chunk])
 let p=0
 function read(){
  let n=0
  for(let shift=0;shift<35;shift+=7){
   if(p===data.length)return null
   const b=data[p++]; n|=(b&127)<<shift
   if(!(b&128))return n
  }
  throw Error('Invalid VarInt')
 }
 const length=read()
 if(length===null||data.length<p+length)return
 if(read()!==0)throw Error('Invalid response')
 const size=read()
 const {version,players,description}=JSON.parse(data.subarray(p,p+size).toString())
 console.log({version,online:players.online,max:players.max,description})
 socket.destroy()
})
