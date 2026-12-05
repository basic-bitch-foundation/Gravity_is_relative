function menu_draw()
    local x = love.graphics.getWidth()/2
    local y = love.graphics.getHeight()/2
    love.graphics.clear(1/255,28/255,56/255)
    love.graphics.setColor(1,1,1)
    love.graphics.polygon("fill", x-22, y- 28, x-22, y+28, x+20,y)
    love.graphics.setLineWidth(12)
    love.graphics.setLineJoin("bevel")
    love.graphics.polygon("line", x- 22, y-28, x- 22, y+28 , x+20, y)
    love.graphics.circle("fill", x- 22, y -28, 6)
    love.graphics.circle("fill",x-22,y+28,6)

    love.graphics.circle(     "fill", x+20,y ,  6)
    love.graphics.setLineWidth(1)
    love.graphics.setLineJoin("miter")

   
end