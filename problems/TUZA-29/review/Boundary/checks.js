// Independent finite checks for proof/ResidualProgress. Run with node checks.js.
// No external services, packages or file access are needed.
"use strict";

function checkBoundary() {
  const U=n=>Array.from({length:n},(_,i)=>i),ch=(A,k)=>k===0?[[]]:A.flatMap((a,i)=>ch(A.slice(i+1),k-1).map(B=>[a,...B])), edge=([a,b])=>String(Math.min(a,b)*20+Math.max(a,b)), sides=t=>ch(t,2).map(edge), dis=(A,B)=>A.every(x=>!B.includes(x)), sep=(A,B)=>dis(sides(A),sides(B));
  // K1 = 0123, K2 = 0145. T uses at most three new vertices.
  // Two exterior pages at T use at most two further vertices.
  // Search in the graph forced just by the blocks, T and the two pages.
  let blocks=[[0,1,2,3],[0,1,4,5]], faces=blocks.map(b=>ch(b,3)), edges=blocks.flatMap(sides);
  let ex=0;
  for (const T of ch(U(9),3).filter(t=>dis(sides(t),edges))){
   const pages=ch(T,2).flatMap(p=>U(11).filter(i=>!T.includes(i)).map(i=>[...p,i]));
   for (const [R,S] of ch(pages,2).filter(([r,s])=>sep(r,s))){
    ++ex;
    const F=[...edges,...sides(T),...sides(R),...sides(S)];
    const avail=pages.filter(p=>sides(p).every(e=>F.includes(e)));
    const aug=ch(avail,2).some(([X,Y])=>sep(X,Y)&&faces[0].some(A=>sep(A,X)&&sep(A,Y)&&faces[1].some(B=>sep(B,A)&&sep(B,X)&&sep(B,Y))));
    if (!aug) throw Error(JSON.stringify({R,S,T}));
   }
  }
  // All simple mark graphs on seven labeled vertices with at most five edges
  // and degrees at most three. In exceptional cases allow any one paid edge.
  const internal=(A,[i,j])=>A.includes(i)===A.includes(j);
  let marked=0, cycles=0;
  const V=U(7), E=ch(V,2),splits=ch(V,3);
  for(let m=0;m<=5;m++) for(const M of ch(E,m)){
   const ds=V.map(i=>M.filter(e=>e.includes(i)).length);
   if(Math.max(...ds)>3) continue;
   ++marked;
   const prices=splits.map(A=>M.filter(e=>!internal(A,e)).length);
   if(Math.min(...prices)<=1) continue;
   ++cycles;
   if(ds.filter(x=>x===2).length!==5||!E.every(e=>splits.some((A,i)=>prices[i]<=2&&internal(A,e)))) throw Error('five marks');
  }
  // Four owners. Consecutive pairs are (xi,yi), and the center is implicit.
  // Enumerate every defect subset hitting the four triples, then all spoke
  // prescriptions and all choices of transversal edge.
  let tests=0;
  const pairs=[[0,1],[2,3],[4,5]], trans=ch([0,2,4],2), triples=[[1,3,5],[0,3,5],[2,1,5],[4,1,3]], D=ch(U(6),2).filter(e=>![...trans,...pairs].map(edge).includes(edge(e)));
  const sidesets=pairs.reduce((A,p)=>A.flatMap(a=>p.map(x=>[...a,x])),[[]]);
  for(let mask=0;mask<1<<D.length;mask++){
   const defects=D.filter((_,i)=>(mask>>i)&1);
   if(!triples.every(t=>defects.some(([a,b])=>t.includes(a)&&t.includes(b))))continue;
   for (const P of sidesets) for(const e of trans){
    ++tests;
    if(!sidesets.some(A=>9-defects.filter(f=>internal(A,f)).length+P.filter(i=>!A.includes(i)).length+Number(!internal(A,e))<=8))throw Error('four owners');
   }
  }
  return {exteriorPairs:ex,markGraphs:marked,exceptionalCycles:cycles,fourOwnerCases:tests};
}

function checkLong() {
  const U=n=>Array.from({length:n},(_,i)=>i), ch=(A,k)=>k===0?[[]]:A.flatMap((a,i)=>ch(A.slice(i+1),k-1).map(B=>[a,...B])), edge=([a,b])=>Math.min(a,b)*40+Math.max(a,b), sides=t=>ch(t,2).map(edge);
  // Build the graph from edges. Find all triangles by vertex triples.
  // Each state is a mask of surviving triangles. The rank recurrence takes
  // or skips a triangle. The cover recurrence chooses one of its three sides.
  let rows=[];
  for (const r of [1,2,3]) {
   const x=1,y=2,v=0,L=U(r).map(i=>[v,3*i+3,3*i+4,3*i+5]);
   const n=3*r+9,K=[...L,[x,n-6,n-5,n-4],[y,n-3,n-2,n-1]];
   const E=new Set([...K.flatMap(sides),edge([v,x]),edge([v,y]),edge([v,n-6]),edge([v,n-3]),...L.flatMap(([,a,b])=>[edge([x,a]),edge([y,b])])]);
   const tris=ch(U(n),3).map(sides).filter(T=>T.every(e=>E.has(e)));
   if(tris.length!==4*(r+2)+2*(r+1))throw Error('triangle count');
   const root=(1<<tris.length)-1, touches=new Map([...E].map(e=>[e,tris.reduce((mask,T,i)=>T.includes(e)?mask|(1<<i):mask,0)]));
   const choices=tris.map(t=>t.map(e=>touches.get(e))), kill=choices.map(t=>t.reduce((m,i)=>m|i,0)), cache=new Map([[0,[0,0]]]);
   function solve(S){
    if(cache.has(S))return cache.get(S);
    const i=31-Math.clz32(S), nu=Math.max(solve(S&~(1<<i))[0],1+solve(S&~kill[i])[0]),tau=1+Math.min(...choices[i].map(m=>solve(S&~m)[1]));
    cache.set(S,[nu,tau]); return [nu,tau]
   }
   const [nu,tau]=solve(root);
   let Lmax=-Infinity,first=Infinity,s=-Infinity,p=Infinity,nP=0;
   // Enumerate each packing once in increasing order. Extendability is
   // equivalent to the residual rank plus the packing size equaling nu.
   function pack(S,start,j){
    nP++;
    const [a,b]=solve(S),f=tau-2*j-b;
    if(f>Lmax){Lmax=f;first=j}else if(f===Lmax)first=Math.min(first,j);
    if(j+a===nu){
     const slack=2*a-b;
     if(slack>s){s=slack;p=j}else if(slack===s)p=Math.min(p,j);
    }
    for(let i=start;i<tris.length;i++)if((S>>i)&1)pack(S&~kill[i],i+1,j+1)
   }
   pack(root,0,0);
   // Some minimum cover contains a triangle iff buying all three sides
   // of one triangle and solving the remaining hypergraph is optimal.
   const triangleInOpt=kill.some(m=>solve(root&~m)[1]+3===tau);
   if(nu!==r+4||tau!==2*r+5||Lmax!==1||first!==r||s!==4||p!==r||(triangleInOpt&&r>=2))throw Error('profile');
   rows.push({r,nP,nu,tau,Lmax,first,s,p,triangleInOpt});
  }
  return rows
}

console.log(checkBoundary());
console.log(checkLong());
