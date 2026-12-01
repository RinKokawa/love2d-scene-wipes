local catalog = {}
catalog.entries = {
  {name="Star Gate", code=[[
float r=dist(x,y,0.5,0.5)*1.41421356;
float a=atan(2.0*y-1.0,2.0*x-1.0);
float threshold=sat(r*(0.65+0.35*cos(5.0*a)));k=step(threshold,p);
]]},
  {name="Heart", code=[[
float r=dist(x,y,0.5,0.5)*1.41421356;
float a=atan(2.0*y-1.0,2.0*x-1.0);
float threshold=sat(dist(x,y+0.3*sqrt(abs(2.0*x-1.0)),0.5,0.56)*1.05);k=step(threshold,p);
]]},
  {name="Keyhole", code=[[
float X=2.0*x-1.0;
float threshold=sat(min(dist(x,y,0.5,0.38)*1.5,max(abs(X)*2.3,abs(y-0.68)*2.0)));k=step(threshold,p);
]]},
  {name="Maple Leaf", code=[[
float r=dist(x,y,0.5,0.5)*1.41421356;
float a=atan(2.0*y-1.0,2.0*x-1.0);
float threshold=sat(r*(0.69+0.21*cos(7.0*a)+0.10*cos(14.0*a)));k=step(threshold,p);
]]},
  {name="Hex Iris", code=[[
float X=2.0*x-1.0;
float Y=2.0*y-1.0;
float threshold=sat(max(abs(Y),0.74*abs(X)+0.26*abs(Y)));k=step(threshold,p);
]]},
  {name="Hourglass", code=[[
float X=2.0*x-1.0;
float Y=2.0*y-1.0;
float threshold=sat(sat(0.5+0.55*abs(X)-0.50*abs(Y)));k=step(threshold,p);
]]},
  {name="Corner Boxes", code=[[
float X=2.0*x-1.0;
float Y=2.0*y-1.0;
float threshold=sat(max(1.0-abs(X),1.0-abs(Y)));k=step(threshold,p);
]]},
  {name="Cross Window", code=[[
float X=2.0*x-1.0;
float Y=2.0*y-1.0;
float threshold=sat(0.72*min(abs(X),abs(Y))+0.28*max(abs(X),abs(Y)));k=step(threshold,p);
]]},
  {name="Cat Ears", code=[[

float threshold=sat(min(1.35*dist(x,y,0.5,0.57),min(abs(x-0.32)*2.4+abs(y-0.30),abs(x-0.68)*2.4+abs(y-0.30))));k=step(threshold,p);
]]},
  {name="Clock", code=[[
float X=2.0*x-1.0;
float Y=2.0*y-1.0;
float threshold=sat(turn(X,Y));k=step(threshold,p);
]]},
  {name="Double Fan", code=[[
float X=2.0*x-1.0;
float Y=2.0*y-1.0;
float threshold=sat(fract(2.0*turn(X,Y)));k=step(threshold,p);
]]},
  {name="Pinwheel", code=[[
float X=2.0*x-1.0;
float Y=2.0*y-1.0;
float threshold=sat(fract(4.0*turn(X,Y)));k=step(threshold,p);
]]},
  {name="Compass Fan", code=[[
float X=2.0*x-1.0;
float Y=2.0*y-1.0;
float threshold=sat(sat(1.28*abs(atan(X,1.02-Y))));k=step(threshold,p);
]]},
  {name="Wipers", code=[[

float threshold=sat(sat(min(atan(x,1.01-y),atan(1.0-x,1.01-y))*0.88));k=step(threshold,p);
]]},
  {name="Pendulum", code=[[
float X=2.0*x-1.0;
float threshold=sat(sat(abs(atan(X,0.03+y))*0.65));k=step(threshold,p);
]]},
  {name="Spiral Groove", code=[[
float X=2.0*x-1.0;
float Y=2.0*y-1.0;
float r=dist(x,y,0.5,0.5)*1.41421356;
float threshold=sat(fract(turn(X,Y)+r*1.7));k=step(threshold,p);
]]},
  {name="Counter Rings", code=[[
float X=2.0*x-1.0;
float Y=2.0*y-1.0;
float r=dist(x,y,0.5,0.5)*1.41421356;
float threshold=sat(alt(floor(r*6.0),turn(X,Y)));k=step(threshold,p);
]]},
  {name="Petal Iris", code=[[
float X=2.0*x-1.0;
float Y=2.0*y-1.0;
float r=dist(x,y,0.5,0.5)*1.41421356;
float threshold=sat(0.58*r+0.42*fract(6.0*turn(X,Y)-r*0.7));k=step(threshold,p);
]]},
  {name="Tide Line", code=[[

float threshold=sat(sat((1.0-y)*0.90+0.05+0.05*sin(x*19.0)));k=step(threshold,p);
]]},
  {name="Zipper", code=[[

float threshold=sat(0.80*x+0.20*tri(y*7.0));k=step(threshold,p);
]]},
  {name="Twin Teeth", code=[[
float X=2.0*x-1.0;
float threshold=sat(0.76*(1.0-abs(X))+0.24*tri(y*6.0));k=step(threshold,p);
]]},
  {name="Arrowhead", code=[[
float Y=2.0*y-1.0;
float threshold=sat(0.70*x+0.30*abs(Y));k=step(threshold,p);
]]},
  {name="Double V", code=[[
float X=2.0*x-1.0;
float Y=2.0*y-1.0;
float threshold=sat(0.66*abs(X)+0.34*abs(Y));k=step(threshold,p);
]]},
  {name="Drip Curtain", code=[[

float threshold=sat(sat(0.76*y+0.15*hash(floor(x*18.0),2.0)+0.09*tri(x*18.0)));k=step(threshold,p);
]]},
  {name="Venetian Blinds", code=[[

float threshold=sat(fract(y*10.0));k=step(threshold,p);
]]},
  {name="Staircase", code=[[

float threshold=sat((x+floor(y*8.0)/8.0)/1.875);k=step(threshold,p);
]]},
  {name="Soft Sweep", code=[[

float threshold=sat(0.10+0.80*x);k=sat((1.20*p-0.10-threshold)/0.18+0.5);
]]},
  {name="Polka Dots", code=[[

float threshold=sat(0.34*x+0.66*tileRadius(x*13.0+0.5*floor(y*8.0),y*8.0));k=step(threshold,p);
]]},
  {name="Checker Beat", code=[[

float threshold=sat(0.5*par(floor(x*12.0)+floor(y*8.0))+0.5*fract(x*12.0));k=step(threshold,p);
]]},
  {name="Brickwork", code=[[

float threshold=sat(0.69*(1.0-y)+0.31*fract(x*9.0+0.5*floor(y*9.0)));k=step(threshold,p);
]]},
  {name="Honeycomb", code=[[

float threshold=sat(hexDistance(x*12.0,y*7.0));k=step(threshold,p);
]]},
  {name="Wire Grid", code=[[

float threshold=sat(min(tri(x*12.0),tri(y*7.0)));k=step(threshold,p);
]]},
  {name="Crystal Corners", code=[[

float threshold=sat(0.5*alt(floor(y*8.0),fract(x*12.0))+0.5*fract(y*8.0));k=step(threshold,p);
]]},
  {name="Triangle Shards", code=[[

float threshold=sat(0.70*hash(floor(x*10.0)+step(1.0,fract(x*10.0)+fract(y*7.0))*0.5,floor(y*7.0))+0.30*y);k=step(threshold,p);
]]},
  {name="Lattice", code=[[

float threshold=sat(choose(par(floor(x*9.0)+floor(y*6.0)),tri(x*9.0),tri(y*6.0)));k=step(threshold,p);
]]},
  {name="Halftone", code=[[

float threshold=sat(0.50*tileRadius(x*32.0,y*18.0)+0.50*(1.0-L));k=step(threshold,p);
]]},
  {name="Dry Brush", code=[[

float threshold=sat(sat(0.78*x+0.16*hash(floor(y*76.0),1.0)+0.06*noise(x*7.0,y*55.0)));k=step(threshold,p);
]]},
  {name="Ink Bloom", code=[[
float r=dist(x,y,0.5,0.5)*1.41421356;
float threshold=sat(0.66*r+0.34*noise(x*9.0,y*9.0));k=sat((1.20*p-0.10-threshold)/0.18+0.5);
]]},
  {name="Ink Splats", code=[[

float threshold=sat(sat(1.52*min(dist(x,y,0.19,0.30),min(dist(x,y,0.63,0.70),dist(x,y,0.85,0.21)))+0.16*noise(x*18.0,y*18.0)));k=step(threshold,p);
]]},
  {name="Paint Roller", code=[[

float threshold=sat(sat(0.80*y+0.12*noise(x*43.0,y*2.0)+0.08*tri(x*37.0)));k=step(threshold,p);
]]},
  {name="Paper Burn", code=[[
float r=dist(x,y,0.5,0.5)*1.41421356;
float threshold=sat(0.55*noise(x*7.0,y*7.0)+0.45*r);k=step(threshold,p);tint=sat(1.0-abs(p-threshold)/0.035);tr=1.0;tg=0.38;tb=0.06;
]]},
  {name="Smoke", code=[[

float threshold=sat(0.66*noise(x*4.0,y*4.0)+0.34*noise(x*13.0,y*13.0));k=sat((1.20*p-0.10-threshold)/0.18+0.5);
]]},
  {name="Snow Bank", code=[[

float threshold=sat(0.74*(1.0-y)+0.26*hash(floor(x*100.0),floor(y*60.0)));k=step(threshold,p);
]]},
  {name="Veins", code=[[

float threshold=sat(abs(2.0*noise(x*7.0,y*5.0)-1.0));k=step(threshold,p);
]]},
  {name="Contour Ink", code=[[

float threshold=sat(fract(2.8*noise(x*4.0,y*4.0)+0.65*y));k=step(threshold,p);
]]},
  {name="Snake Rows", code=[[

float threshold=sat((floor(y*8.0)+alt(floor(y*8.0),x))/8.0);k=step(threshold,p);
]]},
  {name="Parallel Snakes", code=[[
float Y=2.0*y-1.0;
float threshold=sat((floor((1.0-abs(Y))*5.0)+alt(floor((1.0-abs(Y))*5.0),x))/5.0);k=step(threshold,p);
]]},
  {name="Column Shuttle", code=[[
float X=2.0*x-1.0;
float threshold=sat((floor(abs(X)*8.0)+alt(floor(abs(X)*8.0),y))/8.0);k=step(threshold,p);
]]},
  {name="Diagonal Matrix", code=[[

float threshold=sat((floor(x*12.0)+floor(y*8.0)+0.8*x)/19.0);k=step(threshold,p);
]]},
  {name="Waterfall", code=[[
float X=2.0*x-1.0;
float threshold=sat((floor(abs(X)*7.0)+floor(y*9.0)+fract(y*9.0))/16.0);k=step(threshold,p);
]]},
  {name="Grid Pulse", code=[[

float threshold=sat((abs(floor(x*13.0)-6.0)+abs(floor(y*9.0)-4.0)+0.4*fract(x*13.0))/10.4);k=step(threshold,p);
]]},
  {name="Bit Order", code=[[

float threshold=sat((bitOrder(floor(x*16.0))+y)/16.0);k=step(threshold,p);
]]},
  {name="Comb", code=[[

float threshold=sat(alt(floor(y*22.0),x));k=step(threshold,p);
]]},
  {name="Ribbon Relay", code=[[

float threshold=sat(0.68*floor((x*0.7+y*0.3)*8.0)/7.0+0.32*(1.0-y));k=step(threshold,p);
]]},
  {name="Heat Haze", code=[[

sx=x+pulse*(0.10*sin(y*19.0+p*8.0));sy=y+pulse*(0.0);nx=sx;ny=sy;k=sat(3.0*p-1.0);
]]},
  {name="Interlace", code=[[

sx=x+pulse*(0.13*(2.0*par(floor(y*90.0))-1.0)*cos(y*5.0));sy=y+pulse*(0.0);nx=sx;ny=sy;k=sat(3.0*p-1.0);
]]},
  {name="Vertical Wave", code=[[

sx=x+pulse*(0.0);sy=y+pulse*(0.12*sin(y*12.0+p*5.0));nx=sx;ny=sy;k=sat(3.0*p-1.0);
]]},
  {name="Ripple", code=[[
float X=2.0*x-1.0;
float Y=2.0*y-1.0;
float r=dist(x,y,0.5,0.5)*1.41421356;
sx=x+pulse*(0.10*X*sin(26.0*r-p*9.0));sy=y+pulse*(0.10*Y*sin(26.0*r-p*9.0));nx=sx;ny=sy;k=sat(3.0*p-1.0);
]]},
  {name="Dream Drift", code=[[

sx=x+pulse*(0.015*sin(y*5.0));sy=y+pulse*(0.13*cos(x*7.0+p*5.0));nx=sx;ny=sy;k=sat(3.0*p-1.0);
]]},
  {name="Kaleidoscope", code=[[
float X=2.0*x-1.0;
float Y=2.0*y-1.0;
float r=dist(x,y,0.5,0.5)*1.41421356;
sx=x+pulse*(0.65*(r*cos(abs(fract(turn(X,Y)*6.0)-0.5)*2.1)-X));sy=y+pulse*(0.55*(r*sin(abs(fract(turn(X,Y)*6.0)-0.5)*2.1)-Y));nx=sx;ny=sy;k=sat(3.0*p-1.0);
]]},
  {name="Lens Bulge", code=[[
float X=2.0*x-1.0;
float Y=2.0*y-1.0;
float r=dist(x,y,0.5,0.5)*1.41421356;
sx=x+pulse*(-0.39*X*(1.0-r));sy=y+pulse*(-0.39*Y*(1.0-r));nx=sx;ny=sy;k=sat(3.0*p-1.0);
]]},
  {name="Band Glitch", code=[[

sx=x+pulse*((hash(floor(y*13.0),floor(p*9.0))-0.5)*0.38);sy=y+pulse*(0.0);nx=sx;ny=sy;k=sat(3.0*p-1.0);
]]},
  {name="Cross Waves", code=[[

sx=x+pulse*(0.08*sin(13.0*y+5.0*p));sy=y+pulse*(0.07*sin(16.0*x-6.0*p));nx=sx;ny=sy;k=sat(3.0*p-1.0);
]]},
  {name="World Pivot", code=[[

float join=1.0-p;
if(x<join){sx=x/max(join,0.001);sy=0.5+(y-0.5)*(1.0+0.32*p*sx);gain=1.0-0.32*p;}
else{k=1.0;nx=(x-join)/max(p,0.001);ny=0.5+(y-0.5)*(1.0+0.32*(1.0-p)*(1.0-nx));gain=0.72+0.28*p;}
]]},
  {name="Film Lift", code=[[

if(y+p<1.0){sy=y+p;}else{k=1.0;ny=y+p-1.0;}
]]},
  {name="Squeeze H", code=[[
float X=2.0*x-1.0;
float span=max(0.007,abs(2.0*p-1.0));k=step(0.5,p);
if(abs(X)<span){sx=0.5+0.5*X/span;nx=sx;}else{gain=0.08;}
]]},
  {name="Squeeze V", code=[[
float Y=2.0*y-1.0;
float span=max(0.007,abs(2.0*p-1.0));k=step(0.5,p);
if(abs(Y)<span){sy=0.5+0.5*Y/span;ny=sy;}else{gain=0.08;}
]]},
  {name="Postcard", code=[[
float X=2.0*x-1.0;
float Y=2.0*y-1.0;
float extent=max(0.001,1.0-p);
if(max(abs(X),abs(Y))<extent){sx=0.5+0.5*X/extent;sy=0.5+0.5*Y/extent;}else{k=1.0;}
]]},
  {name="Cross Zoom", code=[[

sx=0.5+(x-0.5)/(1.0+1.6*p);sy=0.5+(y-0.5)/(1.0+1.6*p);
nx=0.5+(x-0.5)*(1.75-0.75*p);ny=0.5+(y-0.5)*(1.75-0.75*p);k=p;
]]},
  {name="Flip Tiles", code=[[

float phase=sat((p-0.3*(floor(x*8.0)+floor(y*5.0))/11.0)/0.7);
float span=max(0.001,abs(cos(3.141593*phase)));
float local=2.0*fract(x*8.0)-1.0;
if(abs(local)>span){gain=0.12;k=p;}else{
sx=(floor(x*8.0)+0.5+0.5*local/span)/8.0;nx=sx;k=step(0.5,phase);gain=0.35+0.65*span;}
]]},
  {name="Tunnel", code=[[
float X=2.0*x-1.0;
float Y=2.0*y-1.0;
float radius=max(abs(X),abs(Y));float opening=p*p;
if(radius<opening){k=1.0;nx=0.5+0.5*X/max(opening,0.001);ny=0.5+0.5*Y/max(opening,0.001);}
else{float depth=max(0.01,1.0-opening/max(radius,0.001));sx=0.5+0.5*X*depth;sy=0.5+0.5*Y*depth;gain=0.55+0.45*depth;}
]]},
  {name="Beam Return", code=[[
float X=2.0*x-1.0;
float span=max(0.007,abs(2.0*p-1.0));k=step(0.5,p);
if(abs(X)<span){sx=0.5+0.5*X/span;nx=sx;}else{gain=0.08;}float glow=sat(1.0-abs(X)/max(0.012,0.20*pulse));tint=pulse*glow;tr=0.58;tg=0.92;tb=1.0;
]]},
  {name="Crossfade", code=[[

k=p;
]]},
  {name="Whiteout", code=[[

k=step(0.5,p);tint=pulse*pulse;tr=1.0;tg=1.0;tb=1.0;
]]},
  {name="Blackout", code=[[

k=step(0.5,p);gain=abs(2.0*p-1.0);
]]},
  {name="Silver Gray", code=[[

k=p;gray=pulse;
]]},
  {name="Luma Key", code=[[

float threshold=sat(0.1+0.8*(1.0-L));k=sat((1.20*p-0.10-threshold)/0.18+0.5);
]]},
  {name="Color Distance", code=[[

float threshold=sat(0.1+0.8*D);k=sat((1.20*p-0.10-threshold)/0.18+0.5);
]]},
  {name="RGB Split", code=[[

k=p;shift=0.045*pulse*(0.55+0.45*sin(9.0*y+5.0*p));
]]},
  {name="CRT Shutdown", code=[[
float X=2.0*x-1.0;
float Y=2.0*y-1.0;
float u=abs(2.0*p-1.0);float h=max(0.008,u*u);float w=min(1.0,0.025+5.0*u);
k=step(0.5,p);
if(abs(X)>w || abs(Y)>h){gain=0.02;}else{sy=0.5+0.5*Y/h;ny=sy;tint=(1.0-u)*(1.0-u);tr=0.78;tg=1.0;tb=0.9;}
]]},
  {name="Duotone Print", code=[[

k=sat(p*1.5-0.25+0.28*(hash(floor(x*90.0),floor(y*60.0))-0.5));duo=pulse;
]]},
}
local common=[[
extern Image destination;
extern float progress;
extern float direction;

float sat(float n){return clamp(n,0.0,1.0);}
float tri(float n){return 1.0-abs(2.0*fract(n)-1.0);}
float par(float n){return 2.0*fract(0.5*n);}
float alt(float n,float v){return par(n)<0.5?v:1.0-v;}
float choose(float n,float a,float b){return n<0.5?a:b;}
float dist(float x,float y,float u,float v){return sqrt((x-u)*(x-u)+(y-v)*(y-v));}
float turn(float x,float y){return fract(atan(x,-y)/6.2831853+1.0);}
float hash(float x,float y){float n=mod(x*37.0+y*59.0+13.0,251.0);return mod(n*n*17.0+n*31.0,251.0)/251.0;}
float noise(float x,float y){
 float i=floor(x),j=floor(y),u=fract(x),v=fract(y);
 u=u*u*(3.0-2.0*u);v=v*v*(3.0-2.0*v);
 return mix(mix(hash(i,j),hash(i+1.0,j),u),mix(hash(i,j+1.0),hash(i+1.0,j+1.0),u),v);}
float tileRadius(float x,float y){return dist(fract(x),fract(y),0.5,0.5)*1.41421356;}
float hexDistance(float x,float y){
 float best=1.0;
 for(int row=-1;row<=1;row++){
 float j=floor(y)+float(row);float dx=abs(fract(x-0.5*par(j))-0.5);
 float dy=abs(y-j-0.5);best=min(best,max(dx*2.0,dy*1.5+dx));}
 return best;}
float bitOrder(float i){return par(i)*8.0+par(floor(i/2.0))*4.0+par(floor(i/4.0))*2.0+par(floor(i/8.0));}

vec2 coord(float x,float y){return clamp(vec2(direction<0.0?1.0-x:x,y),0.0,1.0);}
vec4 effect(vec4 color,Image old,vec2 uv,vec2 screen){
 float x=direction<0.0?1.0-uv.x:uv.x,y=uv.y,p=progress,pulse=sin(3.14159265*p);
 vec3 A=Texel(old,uv).rgb,B=Texel(destination,uv).rgb;
 float L=dot(A,vec3(0.30,0.59,0.11)),D=dot(abs(A-B),vec3(0.33333333));
 float sx=x;
 float sy=y;
 float nx=x;
 float ny=y;
 float k=0.0;
 float gain=1.0;
 float tint=0.0;
 float tr=0.0;
 float tg=0.0;
 float tb=0.0;
 float gray=0.0;
 float duo=0.0;
 float shift=0.0;
]]
local finish=[[
 vec3 rgb=mix(Texel(old,coord(sx,sy)).rgb,Texel(destination,coord(nx,ny)).rgb,k);
 if(shift!=0.0){
 rgb.r=mix(Texel(old,coord(sx+shift,sy)).r,Texel(destination,coord(nx+shift,ny)).r,k);
 rgb.b=mix(Texel(old,coord(sx-shift,sy)).b,Texel(destination,coord(nx-shift,ny)).b,k);}
 rgb*=gain;
 float lum=dot(rgb,vec3(0.30,0.59,0.11));
 rgb=mix(rgb,vec3(lum),gray);
 rgb=mix(rgb,vec3(26.0,32.0,70.0)/255.0+vec3(0.85,0.64,0.19)*lum,duo);
 return vec4(mix(rgb,vec3(tr,tg,tb),tint),1.0);
}
]]
function catalog.shaderSource(id)
    return common .. catalog.entries[id-18].code .. finish
end
local lastId, shader
function catalog.draw(id,p,old,nextRoom,direction)
    local g=love.graphics
    if lastId~=id then
        shader=g.newShader(catalog.shaderSource(id))
        lastId=id
    end
    shader:send("progress",p)
    -- Some kernels are symmetric; the compiler may optimize this uniform away.
    if shader:hasUniform("direction") then shader:send("direction",direction) end
    shader:send("destination",nextRoom)
    g.setShader(shader)
    g.draw(old,0,0)
end
return catalog
