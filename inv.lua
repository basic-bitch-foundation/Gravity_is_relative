local inv = {
    x =0, y= 540,
    img = love.graphics.newImage("inv.png"),
    got = true,
    time = 0

}



function inv_draw()
    if inv.got == false then
        love.graphics.setColor(1,1,1)
        love.graphics.draw(inv.img, inv.x,inv.y, 0 , 0.005, 0.005)
    end 
end

function inv_collect(x,y,radius,radius_y)
    if inv.got == false and x + radius > inv.x and x-radius < inv.x + inv.img:getWidth()*0.005 and 
     y+  radius_y > inv.y and y- radius_y < inv.y + inv.img:getHeight()*0.005 then
        inv.got = true
        inv.time = 5
        stat_add()
        announce("inv")
        return true
    end
end     



function inv_timer(dt)
    if inv.time>0 then
        inv.time = inv.time -dt
    end
end


function inv_bar()
    if inv.time> 0 then 
        love.graphics.setColor(1,0,0,0.2)
        love.graphics.setLineWidth(3)
        love.graphics.rectangle("line",300,70,200,20,10,10)
        love.graphics.setColor(1,0,0)
        love.graphics.rectangle("fill",300, 70, inv.time*40,20,10,10)
    end

end
function inv_on()
    return inv.time>0
end







function inv_reset()
    inv.got =true
    inv.time = 0
end


function inv_spawn(px,camera_x)
    if inv.got == true or inv.x + inv.img:getWidth()*0.05< camera_x then
        inv.x = px 
        inv.got = false
        
        return true
    end
    return false 


end







        