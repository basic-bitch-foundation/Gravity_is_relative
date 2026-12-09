local gb = {
    x = 3000,y = 540,got = false, time = 0 ,
    img = love.graphics.newImage("gb.png")


}




function gb_draw()
    if gb.got == false then 
        love.graphics.setColor(1,1,1)
        love.graphics.draw(gb.img,gb.x,gb.y,0,0.16,0.16)
    end
end

function gb_collect(x,y,radius)
    if gb.got == false and x + radius > gb.x and x - radius < gb.x + gb.img:getWidth()*0.16 and y + radius> gb.y and
    y - radius < gb.y + gb.img:getHeight()*0.16 then
        gb.got = true
        gb.time = 10
        stat_add()
    end
end
function gb_timer(dt)
    if gb.time > 0 then
        gb.time = gb.time -dt
    end
end







function gb_bar()
    if gb.time > 0 then
        love.graphics.setColor(1,0.1,0.6,0.2)
        love.graphics.setLineWidth(3)
        love.graphics.rectangle("line",300,100,200,20,10,10)
        love.graphics.setColor(1,0.1,0.6)
        love.graphics.rectangle("fill",300,100,gb.time*20,20,10,10)
    end




end




function gb_mul()
    if gb.time > 0 then
        return 2
    end
    return 1
end
function gb_reset()
    gb.got = false
    gb.time=0
end







    
