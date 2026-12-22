// Original pixel atlas. Optional regeneration with Node 22+, no external packages.
import { deflateSync, crc32 } from "node:zlib";
import { mkdirSync, writeFileSync } from "node:fs";

const width = 192, height = 160;
const rows = Buffer.alloc((width * 4 + 1) * height);
const palette = [
  "11142b","292251","513789","9465df","e7afff","fafffa",
  "12334e","155e7a","1595a3","2ad7c0","9bffdf","ffba52",
  "a74b43","5c587e","a9aedc","dbecff","613862","ae7054"
].map(hex => Buffer.from(hex + "ff", "hex"));
let cell = 0;
function pixel(x,y,c) {
  x = Math.round(x);
  y = Math.round(y);
  if (x < 0 || x >= 48 || y < 0 || y >= 40) return;
  const row = y + Math.floor(cell / 4) * 40;
  palette[c].copy(rows, row * (width * 4 + 1) + 1 + (cell % 4 * 48 + x) * 4);
}
function line(x,y,a,b,c) {
  const count = Math.max(1,Math.abs(a-x),Math.abs(b-y));
  for (let k=0;k<=count;k++) pixel(x+(a-x)*k/count,y+(b-y)*k/count,c);
}
function oval(x,y,w,h,...colors) {
  for (let j=-h;j<=h;j++) for (let i=-w;i<=w;i++) {
    const d = (i/w)**2+(j/h)**2;
    if (d>1) continue;
    const shade = Math.min(colors.length-1,Math.max(1,Math.round((colors.length-1)*(.59-.27*i/w-.32*j/h-.20*d))));
    pixel(x+i,y+j,colors.length===1 || d>.76 ? colors[0] : colors[shade]);
  }
}
function glint(x,y) {
  line(x-2,y,x+2,y,10);
  line(x,y-2,x,y+2,10);
  pixel(x,y,5);
}
function crystal(x,y,w,h) {
  for (let j=0;j<h;j++) {
    const edge = Math.min(w,Math.ceil(j*w*2/h));
    for (let i=-edge;i<=edge;i++) {
      const facet = i===0 ? 10 : i<0 ? (j<h*.45?9:8) : (j<h*.55?7:2);
      pixel(x+i,y+j,Math.abs(i)===edge?0:facet);
    }
  }
  line(x-w+1,y+Math.floor(h/2),x,y+1,5);
}
function beetle(frame) {
  const rest=frame===6, dead=frame===7, attack=frame===5;
  const h=rest?24:dead?25:frame%2===1?20:21;
  const stride=[0,2,0,-2,0,1,0,0][frame];
  for (let i=0;i<3;i++) {
    const x=12+i*9, foot=x+(i-1)*5+stride*(i===1?-1:1);
    const y=dead?h-12:h+(rest?7:12);
    for(let d=-1;d<=1;d++) {
      line(x+d,h,foot+d,y-3,d===0?3:0);
      line(foot+d,y-3,foot+d-2,y,d===0?7:0);
    }
  }
  const face=attack?37:34;
  if (!dead) {
    for(const dir of [-1,1]) {
      const tip=face+7+dir*2;
      line(face,h-2,face+2,h-10,0);
      line(face+2,h-10,tip,h-12+dir*3+stride,0);
      oval(tip,h-12+dir*3+stride,1,1,11);
      line(face+3,h+2,face+8,h+2+dir*(attack?5:2),11);
    }
  }
  oval(face,h+1,7,7,0,1,6,7,8,9);
  if (!rest && !dead) {
    oval(face+3,h,2,2,0,12,11,11);
    pixel(face+3,h-1,5);
  } else line(face+1,h,face+4,h,0);
  oval(28,h,7,9,0,1,2,3,7,9);
  oval(17,h,14,rest?8:11,0,1,2,7,8,9,10);
  if (dead) {
    for(let i=8;i<28;i+=4) line(i,h-5,i+2,h+6,1);
    return;
  }
  crystal(11,h-14,4,13);
  crystal(23,h-13,5,14);
  crystal(17,h-18,5,18);
  line(5,h,17,h+3,10);
  line(17,h+3,28,h-1,8);
  line(9,h+5,16,h+8,3);
  if (frame===4 || frame===1) glint(15,h-14);
}
function silk(x,y) {
  oval(x,y,14,11,0,2,13,14,15,5);
  for(let n=-6;n<=6;n+=3) {
    line(x-10,y+n,x+6,y-6,15);
    line(x-7,y+6,x+10,y+n,4);
  }
  glint(x-7,y-4);
}
function egg(x,y) {
  oval(x,y,6,9,0,16,17,11,15,5);
  line(x-3,y,x,y+2,12);
  line(x,y+2,x+4,y-1,12);
}
for (cell=0;cell<8;cell++) beetle(cell);
cell=8;
crystal(16,6,8,24);
crystal(27,10,9,23);
glint(14,11);
cell=9;
silk(23,20);
cell=10;
egg(18,18);
egg(29,22);
cell=11;
oval(24,22,17,12,0,2,7,8,9,15);
oval(24,19,16,10,0,3,4,14,15,5);
oval(24,19,11,6,9,8,10,15,5);
glint(17,14);
glint(32,22);
cell=12;
for(let i=0;i<4;i++) {
  line(6,23+i,20+i,15+i,14);
  line(20+i,15+i,41,20-i,9);
}
glint(26,18);
cell=13;
silk(23,24);
line(15,18,24,27,1);
line(24,27,33,19,1);
cell=14;
silk(23,25);
egg(19,15);
egg(29,17);
function word(n) {
  const bytes=Buffer.alloc(4);
  bytes.writeUInt32BE(n);
  return bytes;
}
function chunk(name,data) {
  const body=Buffer.concat([Buffer.from(name),data]);
  return Buffer.concat([word(data.length),body,word(crc32(body))]);
}
const target = new URL("../pack/assets/",import.meta.url);
mkdirSync(target,{recursive:true});
writeFileSync(new URL("beetles.png",target),Buffer.concat([
  Buffer.from("89504e470d0a1a0a","hex"),
  chunk("IHDR",Buffer.concat([word(width),word(height),Buffer.from([8,6,0,0,0])])),
  chunk("IDAT",deflateSync(rows)),chunk("IEND",Buffer.alloc(0))
]));
