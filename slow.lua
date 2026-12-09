local slow = {
    x =4000, y= 540, img = love.graphics.newImage("slow.png"),
    got = false,
    time = 0
}

function slow_draw()
    if slow.got == false then
        love.graphics.setColor(1,1,1)
        love.graphics.draw( slow.img,slow.x,slow.y,0.05 ,0.05)
    end
end

function slow_collect(x,y,radius)
    if slow.got == false and x + radius > slow.x and x - radius < slow.x + slow.img:getWidth()*0.05 and 
    y+ radius > slow.y and y- radius < slow.y + slow.img:getHeight()*0.05 then
        slow.got = true
        slow.time = 10
        stat_add()
    end
end

    


function slow_mul()
    if slow.time>0 then
        return 0.6
    end
    return 1
end

function slow_timer(dt)
    if slow.time >    0 then
        slow.time = slow.time - dt
    end
end




function slow_bar()
    if slow.time   > 0 then
        love.graphics.setColor(0,1,1,0.2)
        love.graphics.setLineWidth(3)
        love.graphics.rectangle("line",300,130,200,20,10,10)
        love.graphics.setColor(0,1,1)
        love.graphics.rectangle("fill",300,130,slow.time*20,20,10,10)
    end
end

function slow_reset()
    slow.got = false
    slow.time = 0
end





