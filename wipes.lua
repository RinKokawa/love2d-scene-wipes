local catalog=require("catalog")
local wipes = {}
wipes.names = {"Angled", "Iris", "Ridgeline", "Wind", "Diamonds", "Curtain", "Spiral", "Melt", "Fizzle","Room Scroll","Screen Melt","Sliding Slats","Mosaic","Gold Ring","Hinged Door","Encounter Vortex","Velvet Stage","Visor Sweep"}

for _,entry in ipairs(catalog.entries) do table.insert(wipes.names,entry.name) end

-- Call after the scene is drawn, in the same logical coordinate system.
-- p runs from 0 to 1. Swap the scene and focus point at p = 0.5.
function wipes.draw(effect, p, w, h, direction, cx, cy)
    if p <= 0 or p >= 1 then return end
    local g = love.graphics
    local closing = p <= 0.5
    local cover = 2 * math.min(p, 1 - p)
    local travel = closing and cover or 1 - cover
    local function rect(x, y, width, height)
        if width > 0 and height > 0 then g.rectangle("fill", x, y, width, height) end
    end
    local function band(y, height, fraction)
        local edge = math.floor(w * math.max(0, math.min(1, fraction)) + 0.5)
        local x, width = 0, edge
        if not closing then x, width = edge, w - edge end
        if direction == -1 then x = w - x - width end
        rect(x, y, width, height)
    end
    g.push("all")
    g.setColor(16/255, 21/255, 28/255)
    if cover >= 1 then
        rect(0, 0, w, h)
    elseif effect == 1 then
        local tilt = h * 0.27
        for y = 0, h-1 do band(y, 1, (travel*(w+tilt)-tilt+tilt*y/h)/w) end
    elseif effect == 2 then
        local dx, dy = math.max(cx,w-cx), math.max(cy,h-cy)
        local radius = (1-cover)*math.sqrt(dx*dx+dy*dy)
        for y = 0, h-1 do
            local chord = radius*radius-(y-cy)^2
            if chord <= 0 then rect(0,y,w,1)
            else
                local half = math.sqrt(chord)
                local left, right = math.floor(cx-half), math.ceil(cx+half)
                rect(0,y,left,1)
                rect(right,y,w-right,1)
            end
        end
    elseif effect == 3 then
        for x = 0, w-1 do
            local ridge = math.abs((x+9)%96-48)*0.75 + math.abs(x%31-15)*0.36
            local y = math.floor(h+ridge-(h+43)*travel+0.5)
            if closing then rect(x,y,1,h-y) else rect(x,0,1,y) end
        end
    elseif effect == 4 then
        for y = 0,h-1,3 do band(y,3,(travel-(y*37%89)/89*0.34)/0.66) end
    elseif effect == 5 then
        local tile = 24
        for y=0,h+tile,tile do
            for x=0,w+tile,tile do
                local rank = direction == -1 and w-x or x
                if not closing then rank = w-rank end
                local r = tile*math.max(0,math.min(1,(cover-rank/w*0.35)/0.65))
                if r>0 then g.polygon("fill",x,y-r,x+r,y,x,y+r,x-r,y) end
            end
        end
    elseif effect == 6 then
        local half = math.ceil(h*cover/2)
        rect(0,0,w,half)
        rect(0,h-half,w,half)
    elseif effect == 7 then
        local tile = 16
        local cols, rows = math.ceil(w/tile), math.ceil(h/tile)
        local rank = 0
        local function cell(x,y)
            local order = closing and rank or cols*rows-1-rank
            if order < cover*cols*rows then rect(x*tile,y*tile,tile,tile) end
            rank = rank + 1
        end
        for ring=0,math.floor((math.min(cols,rows)-1)/2) do
            local right, bottom = cols-1-ring, rows-1-ring
            for x=ring,right do cell(x,ring) end
            for y=ring+1,bottom do cell(right,y) end
            if bottom>ring then for x=right-1,ring,-1 do cell(x,bottom) end end
            if right>ring then for y=bottom-1,ring+1,-1 do cell(ring,y) end end
        end
    elseif effect == 8 then
        for x=0,w-1,4 do
            local delay=0.18+0.09*math.sin(x*0.052)+0.06*math.sin(x*0.13)+0.03*math.cos(x*0.31)
            local t=math.max(0,math.min(1,(travel-delay)/(1-delay)))
            local edge=math.floor(h*t*(0.45+0.55*t)+0.5)
            if closing then rect(x,0,4,edge) else rect(x,edge,4,h-edge) end
        end
    elseif effect == 9 then
        local seed=137
        for y=0,h-1,4 do
            for x=0,w-1,4 do
                seed=(seed*16807)%2147483647
                if seed/2147483647 < cover then rect(x,y,4,4) end
            end
        end
    end
    g.pop()
end
-- Both textures must have the same dimensions and share logical coordinates.
local sceneShader
local sceneShaderCode = [[
extern Image destination;
extern vec2 size;
extern float mode;
extern float progress;
extern float direction;
vec4 effect(vec4 color, Image source, vec2 uv, vec2 screen) {
    float t = smoothstep(0.0, 1.0, progress);
    if (mode < 13.5) {
        float wave = sin(3.14159265 * progress);
        float block = 1.0 + floor(23.0 * wave * wave);
        vec2 sampleUV = (floor(uv*size/block)*block+0.5)/size;
        return mix(Texel(source,sampleUV), Texel(destination,sampleUV),
                   clamp((progress-0.35)/0.30,0.0,1.0));
    }
    if (mode < 14.5) {
        vec2 center = vec2(direction>0.0?0.62:0.38,0.52)*size;
        float radius = t*(length(max(center,size-center))+10.0);
        float dist = distance(floor(uv*size),center);
        vec4 base = dist<radius ? Texel(destination,uv) : Texel(source,uv);
        float rim = max(0.0,1.0-abs(dist-radius)/min(7.0,1.0+radius*0.18));
        return mix(base,vec4(1.0,0.812,0.282,1.0),rim);
    }
    float pulse=sin(3.14159265*progress);
    if(mode>17.5){
        vec2 pixel=floor(uv*size);
        float dist=t*(size.y+28.0)-14.0-pixel.y;
        vec4 base=dist>=0.0?Texel(destination,uv):Texel(source,uv);
        float lum=dot(base.rgb,vec3(0.30,0.59,0.11));
        vec3 tint=vec3(0.20*lum,0.471+0.45*lum,0.529+0.4*lum);
        float stripe=mod(pixel.y,3.0)<1.0?0.55:1.0;
        return vec4(mix(base.rgb,tint*stripe,max(0.0,1.0-abs(dist)/12.0)),base.a);
    }
    if(mode>16.5){
        float edge=(size.x*0.5+12.0)*pulse*pulse-10.0*uv.y*uv.y;
        float u=min(uv.x,1.0-uv.x)*size.x;
        if(u>=edge) return progress>=0.5?Texel(destination,uv):Texel(source,uv);
        float fold=0.5+0.5*cos(6.2831853*(edge-u)/18.0);
        vec3 cloth=vec3(74.0,14.0,32.0)+fold*vec3(77.0,22.0,25.0);
        return vec4((edge-u<2.0?vec3(205.0,145.0,66.0):cloth)/255.0,1.0);
    }
    if(mode>15.5){
        vec2 delta=(uv-0.5)*size;
        float weight=max(0.0,1.0-length(delta)/length(size*0.5));
        float twist=direction*3.8*pulse*weight*weight;
        mat2 spin=mat2(cos(twist),sin(twist),-sin(twist),cos(twist));
        vec2 sampleUV=clamp(0.5+(1.0-0.36*pulse)*(spin*delta)/size,0.0,1.0);
        return mix(Texel(source,sampleUV),Texel(destination,sampleUV),
                   clamp((progress-0.35)/0.30,0.0,1.0));
    }
    float a=t*1.57079633;
    float depth=0.32*sin(a);
    float u=direction>0.0?uv.x:1.0-uv.x;
    float denom=cos(a)-depth*u;
    if (denom<=0.0) return Texel(destination,uv);
    float panel=u/denom;
    float v=(uv.y-0.5)*(1.0+depth*panel)+0.5;
    if(panel>1.0 || v<0.0 || v>=1.0) return Texel(destination,uv);
    vec4 frame=Texel(source,vec2(direction>0.0?panel:1.0-panel,v));
    return vec4(frame.rgb*(1.0-0.62*t),frame.a);
}
]]
local slice
function wipes.compose(effect,p,old,nextRoom,dir)
    local g=love.graphics
    local w,h=old:getDimensions()
    slice=slice or g.newQuad(0,0,1,1,w,h)
    local function strip(x,y,width,height,dx,dy)
        slice:setViewport(x,y,width,height,w,h)
        g.draw(old,slice,dx,dy)
    end
    local travel=math.floor(w*p*p*(3-2*p)+0.5)*dir
    g.push("all")
    g.setColor(1,1,1)
    g.draw(nextRoom,0,0)
    if effect==10 then
        g.draw(old,-travel,0)
        g.draw(nextRoom,dir*w-travel,0)
    elseif effect==11 then
        for x=0,w-1,4 do
            local delay=0.13+0.10*math.sin(x*0.052)+0.03*math.cos(x*0.31)
            local t=math.max(0,(p-delay)/(1-delay))
            strip(x,0,math.min(4,w-x),h,x,math.floor(h*t*(0.45+0.55*t)+0.5))
        end
    elseif effect==12 then
        for y=0,h-1,12 do
            local sign=math.floor(y/12)%2==0 and 1 or -1
            strip(0,y,w,math.min(12,h-y),sign*travel,y)
        end
    elseif effect>=13 and effect<=18 then
        if p<=0 then g.draw(old,0,0)
        elseif p<1 then
            sceneShader=sceneShader or g.newShader(sceneShaderCode)
            sceneShader:send("destination",nextRoom)
            sceneShader:send("size",{w,h})
            sceneShader:send("mode",effect)
            sceneShader:send("progress",p)
            sceneShader:send("direction",dir)
            g.setShader(sceneShader)
            g.draw(old,0,0)
        end
    elseif effect>=19 and effect<=#wipes.names then
        if p<=0 then g.draw(old,0,0)
        elseif p<1 then catalog.draw(effect,p,old,nextRoom,dir) end
    end
    g.pop()
end
return wipes
