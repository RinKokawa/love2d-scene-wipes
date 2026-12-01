local wipes = require("wipes")
local g = love.graphics
local W, H = 320, 180
local landscape
local numberEntry
local canvas, elapsed, old, nextRoom
local effect, room, x, dir, slow = 2, 1, 50, 1, false

function love.load()
    love.window.setMode(960,600,{resizable=true,minwidth=480,minheight=300})
    love.window.setTitle("Snowline | Scene Wipes")
    g.setDefaultFilter("nearest","nearest")
    canvas,old,nextRoom = g.newCanvas(W,H),g.newCanvas(W,H),g.newCanvas(W,H)
end

local function start(direction)
    elapsed, dir = 0, direction
    if effect>=10 then
        g.push("all")
        g.setCanvas(old)
        landscape(room,x)
        g.setCanvas(nextRoom)
        landscape(3-room,dir>0 and 12 or W-12)
        g.pop()
    end
end

function love.keypressed(key, _, repeatKey)
    if repeatKey then return end
    if numberEntry then
        if key=="escape" then numberEntry=nil
        elseif key=="return" or key=="kpenter" then
            local id=tonumber(numberEntry)
            if id and wipes.names[id] then effect=id;start(1) end
            numberEntry=nil
        elseif key=="backspace" then numberEntry=numberEntry:sub(1,-2)
        elseif key:match("^%d$") and #numberEntry<2 then numberEntry=numberEntry..key end
        return
    end
    if key=="g" then numberEntry="";return end
    if key=="up" or key=="down" then
        effect=(effect-1+(key=="down" and 1 or -1))%#wipes.names+1
        start(1)
        return
    end
    local shortcuts={q=10,w=11,e=12,a=13,d=14,f=15,z=16,x=17,c=18}
    local n = tonumber(key) or shortcuts[key]
    if n and wipes.names[n] then effect=n; start(1)
    elseif key=="space" and not elapsed then start(1)
    elseif key=="s" then slow=not slow end
end

function love.update(dt)
    if elapsed then
        local nextTime = elapsed + dt*(slow and 0.25 or 1)
        if elapsed<0.2 and nextTime>=0.2 then
            elapsed=0.2
            room=3-room
            x=dir>0 and 12 or W-12
        elseif nextTime>=0.4 then elapsed=nil
        else elapsed=nextTime end
    else
        local speed=(love.keyboard.isDown("right") and 1 or 0)-(love.keyboard.isDown("left") and 1 or 0)
        x=math.max(4,math.min(W-4,x+85*dt*speed))
        if x==4 or x==W-4 then start(speed) end
    end
end

landscape = function(id,position)
    local dusk = id==1
    if dusk then g.clear(0.82,0.55,0.55) else g.clear(0.19,0.24,0.37) end
    g.setColor(1,0.87,0.71)
    g.circle("fill",dusk and 68 or 230,36,12)
    for i=0,5 do
        local px=i*76-30
        local y=34+i*19%49
        if not dusk then px=W-px end
        g.setColor(dusk and 0.62 or 0.36,dusk and 0.47 or 0.44,0.54)
        g.polygon("fill",px-115,160,px,y,px+115,160)
        g.setColor(0.92,0.83,0.81)
        g.polygon("fill",px-18,y+(160-y)*18/115,px,y,px+18,y+(160-y)*18/115,px+2,y+8,px-4,y+13)
    end
    g.setColor(0.21,0.24,0.29)
    for i=0,50 do
        local tx=i*53%329
        g.polygon("fill",tx-6,149,tx,139-i*11%24,tx+6,149)
    end
    g.rectangle("fill",0,148,W,32)
    g.setColor(0.87,0.83,0.78)
    g.rectangle("fill",0,148,W,3)
    local px=math.floor(position)
    g.setColor(0.15,0.25,0.32)
    g.rectangle("fill",px-3,139,6,9)
    g.setColor(1,0.78,0.61)
    g.rectangle("fill",px-2,134,5,5)
    g.setColor(0.72,0.26,0.29)
    g.rectangle("fill",px-3,133,6,3)
    g.rectangle("fill",px-5,136,4,4)
end

function love.draw()
    g.setCanvas(canvas)
    if elapsed and effect>=10 then
        wipes.compose(effect,elapsed/0.4,old,nextRoom,dir)
    else
        landscape(room,x)
        if elapsed then wipes.draw(effect,elapsed/0.4,W,H,dir,x,140) end
    end
    g.setCanvas()
    g.clear(0.06,0.08,0.11)
    local w,h=g.getDimensions()
    local scale=math.min(w/W,(h-48)/H)
    g.setColor(1,1,1)
    g.draw(canvas,(w-W*scale)/2,(h-48-H*scale)/2,0,scale,scale)
    g.printf((numberEntry and ("Go to #"..numberEntry.."_  Enter / Esc") or (effect.." / "..#wipes.names.."  "..wipes.names[effect])).."   |   "..(slow and "0.25x" or "1x").."   |   G: number   Up/Down: browse   Space: replay   S: speed",0,h-32,w,"center")
end
