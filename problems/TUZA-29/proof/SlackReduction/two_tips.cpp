// Two simultaneous blocked wedges, finite check for h=2..4 on <=8 points.
// Joint pruning checks only actual packing/cover witnesses.
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
using Bits = uint64_t;
constexpr Bits bit(int i) { return Bits(1)<<i; }
int first(Bits b) { return __builtin_ctzll(b); }
int size(Bits b) { return __builtin_popcountll(b); }
int h,n;
Bits all, book[8][8], conflicts[56], absent[2];
std::array<Bits,3> books[56];
uint64_t calls,borders;
void initialize(){
 int m=0;
 for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++){
  book[a][b]|=bit(m);
  book[a][c]|=bit(m);
  book[b][c]|=bit(m++);
 }
 all=bit(m)-1;
 m=0;
 for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++){
  books[m]={book[a][b],book[a][c],book[b][c]};
  conflicts[m++]=book[a][b]|book[a][c]|book[b][c];
 }
 for(int i=0;i<2;i++)absent[i]=all&~(book[0][2+i]|book[1][2+i]);
}
// The returned nonzero mask is a k-packing. The parameter k is positive.
Bits packing(Bits family,int k){
 while(size(family)>=k){
  int i=first(family);
  if(k==1)return bit(i);
  if(Bits rest=packing(family&~conflicts[i],k-1))return rest|bit(i);
  family^=bit(i);
 }
 return 0;
}
// Every cover must purchase one of three sides of the first member.
bool cheap(Bits family,int k){
 if(!family)return true;
 if(size(family)>k*(n-2))return false;
 for(auto through:books[first(family)])if(cheap(family&~through,k-1))return true;
 return false;
}
// Can we find a subfamily of rank below h with cost at least 2h-2?
bool border(Bits family){
 if(cheap(family,2*h-3))return false;
 Bits p=packing(family,h);
 if(!p)return true;
 // Every desired subfamily must omit a member of p.
 for(;p;p&=p-1)if(border(family^bit(first(p))))return true;
 return false;
}
// included is required. undecided rows can individually be added without
// an (h+1)-packing or an h-packing avoiding either prescribed wedge.
bool search(Bits included,Bits undecided){
 ++calls;
 if(cheap(included|undecided,2*h-2))return false;
 if(!cheap(included,2*h-2)){
  ++borders;
  if(border(included))return false;
  printf("Exception mask %llu\n",(unsigned long long)included);
  return true;
 }
 Bits x=bit(first(undecided));
 undecided^=x;
 Bits with=included|x, next=undecided;
 for(Bits left=undecided;left;left&=left-1){
  int j=first(left);
  Bits b=bit(j), available=with&~conflicts[j];
  if(packing(available,h)
    || ((b&absent[0])&&packing(available&absent[0],h-1))
    || ((b&absent[1])&&packing(available&absent[1],h-1)))
    next^=b;
 }
 return search(with,next)||search(included,undecided);
}
int main(int argc,char**argv){
 assert(argc==3);
 n=atoi(argv[1]);h=atoi(argv[2]);
 assert(4<=n&&n<=8&&2<=h&&h<=4);
 initialize();
 bool exception=search(0,all&~book[0][1]);
 printf("n=%d h=%d nodes=%llu border_checks=%llu exception=%d\n",
  n,h,(unsigned long long)calls,(unsigned long long)borders,exception);
 return int(exception);
}
