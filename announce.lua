local time = 0 
local img
local potion_ann = love.graphics.newImage("coin_magnet_announce.png")
local inv_ann = love.graphics.newImage("Invincible_announce.png")
local gb_ann = love.graphics.newImage("gravity_announce.png")
local slow_ann = love.graphics.newImage("SLOW_announce.png")




function announce(perk)
    if perk == "potion" then 
        img = potion_ann
    elseif perk == "inv" then
        img = inv_ann
    elseif perk == "gb" then
        img = gb_ann
    elseif perk == "slow" then
        img = slow_ann
    end
    time = 1
    sounds.perk_coll:play()
end


function ann_timer(dt)
    if time> 0 then
        time = time - dt
        return true
    end
    return false
end









function ann_on()
    return time > 0
end



function ann_reset()
    time=0

end




function ann_draw()
    if time > 0 then 
        love.graphics.setColor(0,0,0,0.5)
        love.graphics.rectangle("fill",0,0,800,600)
        love.graphics.setColor(1,1,1)
        love.graphics.draw(img,400,300,0,0.3,0.3,img:getWidth()/2, img:getHeight()/2)
    end
end




