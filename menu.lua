function menu_draw()
    local x = love.graphics.getWidth()/2
    local y = love.graphics.getHeight()/2

    love.graphics.setColor(1,1,1)
    love.graphics.polygon("fill", x-30, y-40, x-30,y+40,x+30,y)
end