local x = 400                                                                                                                                                                          
local y = 300
local radius = 20 
local velocity_y = 0
local gravity = 1000*3

local floorY = 580

local velocity_x = 0 
local speed = 400
local ceilingY = 0
local gravity_flip = false
local camera_x = 0
local timer = 0
local bg

local sprites= {}
local frame = 1
local anim_timer = 0
local anim_speed = 1/12
local sprite_y = 3


local pillars = {}
local pillar_width = 40
local pillar_gap = 1000
local min_gap = 300
local max_gap= 600
local min_height = 60 
local max_height = 240
 


local game_over = false
function love.load()

    function pillar()
        local height= math.random(min_height , max_height)
        local pillar_y
        local side = math.random(1,2)

        if side ==1 then
            pillar_y = floorY- height
        else 
            pillar_y = ceilingY +20
        end
        table.insert(pillars, {
            x = pillar_gap, y = pillar_y, height = height
        })

        pillar_gap = pillar_gap + pillar_width+ math.random(min_gap, max_gap)
    end
        
    for i = 1, 7 do
        sprites[i] = love.graphics.newImage(i..".png")
    end
    bg = love.graphics.newImage("bg.png")
end


function love.update(dt)
    if game_over then
        return
    end
    anim_timer =  anim_timer+dt
    if anim_timer >= anim_speed then 
        frame = (frame %7) +1
        anim_timer = anim_timer -anim_speed
    end
    x = x + velocity_x*dt
    camera_x = x- 400
    while pillar_gap < camera_x + love.graphics.getWidth() + 600 do 
        pillar()
    end
    for i = #pillars, 1, -1 do 
        if pillars[i].x + pillar_width < camera_x then
            table.remove(pillars,i)
        end
    end
    timer = timer + dt

    if gravity_flip == false then
        velocity_y = velocity_y + gravity*dt
        sprite_y =3

    elseif gravity_flip == true then
        velocity_y = velocity_y -gravity*dt
        sprite_y = -3
    end

    

    
    

    

    

    function love.keypressed(key)
        if key == "space" and  gravity_flip == false then
            
            gravity_flip = true


        elseif key == "space" and  gravity_flip == true then
            
            
            gravity_flip = false

            
        

        end
    end

    if timer >= 3 then
        velocity_x = speed
    end


   
            
    y = y + velocity_y*dt

    

    if y + radius >= floorY then 
        y = floorY-radius
        velocity_y = 0
        
    end
    
    if y-radius <= ceilingY + 20 then
        y = ceilingY + radius+ 20
        velocity_y = 0
        
    end


        
    
   

    


end





function love.draw()

    local width = love.graphics.getWidth()
    local height = love.graphics.getHeight()
    local sx = width/ bg:getWidth()
    local sy = height/  bg:getHeight()
    local bgx = -(camera_x%width)

    
    love.graphics.setColor(1,1,1)
    love.graphics.draw(bg,bgx ,0 ,0, sx, sy)
    love.graphics.draw(bg, bgx+width,0,0,sx,sy)
    love.graphics.push()
    love.graphics.translate(-camera_x,0)
    love.graphics.setColor(0.2, 0.8, 0.2)
    love.graphics.rectangle("fill", camera_x, floorY, love.graphics.getWidth()*2, 20)
    love.graphics.setColor(0.2, 0.8, 0.2)
    love.graphics.rectangle("fill", camera_x, ceilingY, love.graphics.getWidth()*2, 20)
    for i, pillar in ipairs(pillars) do
        love.graphics.rectangle("fill", pillar.x, pillar.y, pillar_width, pillar.height)
    end

    love.graphics.setColor(1,1,1)
    love.graphics.draw(sprites[frame], x, y,0,3,sprite_y,sprites[frame]:getWidth()/2 , sprites[frame ]:getHeight()/2 )
    love.graphics.pop()

end 
