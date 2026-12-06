local potion = {
    x = 900,
    y = 500,
    img = love.graphics.newImage("potion.png"),
    collected = false,
    time = 0,
    magnet_radius = 250,
    coin_spd
}

function potion_draw()
    if potion.collected == false  then
        love.graphics.setColor(1,1,1)
        love.graphics.draw(potion.img,potion.x,potion.y,0,0.05,0.05)
    end

    
end
function potion_collect(x,y,radius)
    if potion.collected == false and x + radius >potion.x and 
    x-radius < potion.x + potion.img:getWidth()*0.05 and
    y + radius > potion.y and
    y-radius<  potion.y+ potion.img:getHeight()*0.05 then
        potion.collected = true
        potion.time = 10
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




function potion_coin(coins,x,y)
    if potion.time > 0 then
        for i, coin in ipairs(coins) do 
            local dx = x - coin.x
             
            local dy = y - coin.y 
            local distance = math.sqrt(dx*dx + dy*dy)
            if distance <= potion.magnet_radius then
                coin.attracted = true
                local travel = distance / potion.coin_spd
            end
        end
    end


end

   
