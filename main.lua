local x = 400                                                                                                                                                                          
local y = 480
local radius = 20
local velocity_y = 0
local gravity = 12000*9

local floorY = 500

local velocity_x = 0 
local speed = 400
local ceilingY = 0
local is_on_floor = true



function love.update(dt)

    

    
    if love.keyboard.isDown("d") then
        velocity_x = speed
    end
    if love.keyboard.isDown("a") then
        velocity_x = -speed
    end

    

    x = x + velocity_x*dt

    function love.keypressed(key)
        if key == "space" and is_on_floor then
            velocity_y = velocity_y -gravity*dt
            is_on_floor = false


        elseif key == "space" and not is_on_floor then
            velocity_y = 0
            velocity_y = velocity_y + gravity*dt
        

        end
    end


   y = y + velocity_y*dt
            


    

    if y + radius >= floorY then 
        y = floorY-radius
        velocity_y = 0
        is_on_floor= true
    end
    
    if y-radius <= ceilingY + 20 then
        y = ceilingY + radius+ 20
        velocity_y = 0
        is_on_floor = false
    end


        
    
   

    y = y + velocity_y*dt


end





function love.draw()
    love.graphics.setColor(0.2, 0.8, 0.2)
    love.graphics.rectangle("fill", 0, floorY, love.graphics.getWidth(), 20)
    love.graphics.setColor(0.2, 0.8, 0.2)
    love.graphics.rectangle("fill", 0, ceilingY, love.graphics.getWidth(), 20)

    love.graphics.setColor(1,1,1)
    love.graphics.circle("fill", x, y, radius)
end
