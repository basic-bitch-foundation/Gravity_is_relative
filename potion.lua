local potion = {
    x = 0,
    y = 500,
    img = love.graphics.newImage("potion.png"),
    collected = true,
    time = 0,
    magnet_radius = 250,
    coin_spd = 800
}

function potion_draw()
    if potion.collected == false  then
        love.graphics.setColor(1,1,1)
    
        love.graphics.draw(potion.img,potion.x,potion.y,0,0.09,0.09)
    end

    
end
function potion_collect(x,y,radius,radius_y)
    if potion.collected == false and x + radius >potion.x and 
    x-radius < potion.x + potion.img:getWidth()*0.09 and
    y + radius_y > potion.y and
    y-radius_y<  potion.y+ potion.img:getHeight()*0.09 then
        potion.collected = true        
        potion.time = 10
        stat_add()
        announce("potion")
        return true
    end
end



function potion_timer(dt)
    if potion.time > 0 then
        potion.time = potion.time - dt
    end
end





function potion_bar()
    if potion.time > 0 then
        love.graphics.setColor(0,1,0, 0.2)
        love.graphics.setLineWidth(3)
        love.graphics.rectangle("line",300,40,200,20, 10,10)
        love.graphics.setColor(0,1,0)
        love.graphics.rectangle("fill",300,40,potion.time*20,20, 10,10)
    end
end




function potion_coin(coins,x,y,velocity_x, velocity_y,dt)
    for i, coin in ipairs(coins) do
        local dx = x - coin.x 
        local dy = y - coin.y
        local distance = math.sqrt(dx*dx + dy*dy)

        if potion.time>0 and distance <= potion.magnet_radius then
            coin.attracted = true
        end
        if coin.attracted and distance > 5 then
            local travel = distance / potion.coin_spd
            local future_x = x + velocity_x  * travel
            local future_y = y+ velocity_y *travel
            dx = future_x -coin.x
            
            dy = future_y - coin.y
            local length = math.sqrt(dx*dx + dy*dy)
            if length > 0 then 
                coin.vx = dx /length * potion.coin_spd
                coin.vy = dy /length* potion.coin_spd
                coin.x = coin.x + coin.vx*dt
                coin.y = coin.y + coin.vy *dt
            end
        end
    end
end
function coin_reset()
    potion.collected =true
    potion.time = 0
end   


function potion_spawn(px,camera_x)
    if potion.collected == true or potion.x + potion.img:getWidth()*0.05 < camera_x then
        potion.x = px
        potion.collected = false
        
        return true
    end
    return false
end





   
