local perk = 0



function stat_add()
    perk = perk +1
end

function stat_reset()
    perk = 0
end





function stat_draw(timer,coin,over)
    love.graphics.setColor(1,1,1)
    love.graphics.draw(over, 400,125,0,1,1,over:getWidth()/2, over:getHeight()/2)

    



    love.graphics.printf("seconds:".. timer , 0 ,210,800,"center")
    love.graphics.printf("coins:"..coin,0,250,800,"center")
    love.graphics.printf("perks gained".. perk, 0,290,800,"center")
    love.graphics.rectangle("fill"290,355,220,"center")
    love.graphics.printf("lemme try!", 290, 355, 220, "center")
    
    
    love.graphics.setColor(1,1,1)
end







    

    
