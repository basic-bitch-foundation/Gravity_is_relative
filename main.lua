local x = 400                                                                                                                                                                          
local y = 480
local radius = 20
local velocity_y = 0
local gravity = 1200
local jump_velocity = -600
local floorY = 500
local is_on_floor = true
local velocity_x = 0 
local speed = 400


function love.update(dt)
    if love.keyboard.isDown("w") and is_on_floor then
        velocity_y = jump_velocity
        is_on_floor = false
    end
    velocity_x = 0
    if not is_on_floor  then

        velocity_y = velocity_y + gravity *dt
    end
    if love.keyboard.isDown("d") then
        velocity_x = speed
    end
    if love.keyboard.isDown("a") then
        velocity_x = -speed
    end

    y= y + velocity_y*dt

    x = x + velocity_x*dt
    
    if y + radius >= floorY then 
        y = floorY-radius
        velocity_y = 0
        is_on_floor = true
    end

end





function love.draw()
    love.graphics.setColor(0.2, 0.8, 0.2)
    love.graphics.rectangle("fill", 0, floorY, love.graphics.getWidth(), 20)
    

    love.graphics.setColor(1,1,1)
    love.graphics.circle("fill", x, y, radius)
    
end


