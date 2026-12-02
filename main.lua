local x = 400                                                                                                                                                                          
local y = 480
local radius = 20
local velocity_y = 0
local gravity = 1000

local floorY = 500

local velocity_x = 0 
local speed = 400
local ceilingY = 0
local gravity_flip = false
local camera_x = 0
local timer = 0



function love.update(dt)
    x = x + velocity_x*dt
    camera_x = x- 400
    timer = timer + dt

    if gravity_flip == false then
        velocity_y = velocity_y + gravity*dt

    elseif gravity_flip == true then
        velocity_y = velocity_y -gravity*dt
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
    love.graphics.push()
    love.graphics.translate(-camera_x,0)
    love.graphics.setColor(0.2, 0.8, 0.2)
    love.graphics.rectangle("fill", camera_x, floorY, love.graphics.getWidth()*2, 20)
    love.graphics.setColor(0.2, 0.8, 0.2)
    love.graphics.rectangle("fill", camera_x, ceilingY, love.graphics.getWidth()*2, 20)

    love.graphics.setColor(1,1,1)
    love.graphics.circle("fill", x, y, radius)
    love.graphics.pop()

end
