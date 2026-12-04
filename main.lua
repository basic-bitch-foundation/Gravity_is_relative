local x = 400                                                                                                                                                                          
local y = 300
local radius = 20 
local velocity_y = 0
local gravity = 1000*3

local floorY = 500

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
local anim_speed = 0.1
local sprite_y = 3

function love.load()
    for i = 1, 7 do
        sprites[i] = love.graphics.newImage(i..".png")
    end
    bg = love.graphics.newImage("bg.png")
end


function love.update(dt)
    anim_timer = anim_timer + speed
    if anim_timer >= anim_speed then 
        frame = (frame %7) +1
        anim_timer = anim_timer -anim_speed
    end
    x = x + velocity_x*dt
    camera_x = x- 400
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

    love.graphics.setColor(1,1,1)
    love.graphics.draw(sprites[frame], x, y,0,3,sprite_y,sprites[frame]:getWidth()/2 , sprites[frame ]:getHeight()/2 )
    love.graphics.pop()

end 
