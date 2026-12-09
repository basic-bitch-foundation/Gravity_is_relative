local perk = 0
 local blur= love.graphics.newShader([[vec4 effect(vec4 color, Image tex, vec2 uv, vec2 screen){
    
    
    
    vec2 p  = 3.0/ love_ScreenSize.xy;
    vec4 c= Texel(tex, uv) * 0.4;
    c+= Texel (tex, uv + vec2(p.x,0)) * 0.15;
    c+= Texel(tex, uv - vec2(p.x,0)) * 0.15;
    c+= Texel(tex, uv + vec2(0,p.y)) * 0.15;
    c+= Texel(tex, uv - vec2(0,p.y)) * 0.15;
    return c* color;

    
    }



    ]])



function stat_add()
    perk = perk +1
end

function stat_reset()
    perk = 0
end





function stat_draw(timer,coin,over)
    love.graphics.setColor(1,1,1)
    love.graphics.setShader(blur)
    love.graphics.draw(canvas,0,0)
    love.graphics.setShader()
        
    love.graphics.setColor(0,0,0,0.3)
    love.graphics.rectangle("fill",0,0,800,600)

    love.graphics.setColor(1,1,1)
    love.graphics.draw(over, 400,125,0,1,1,over:getWidth()/2, over:getHeight()/2)

    



    love.graphics.printf("seconds:"..math.floor(timer) , 0 ,210,800,"center")
    love.graphics.printf("coins:"..coin,0,250,800,"center")
    love.graphics.printf("perks gained:".. perk, 0,290,800,"center")
    love.graphics.rectangle("fill",290,345,220,50,10)
    love.graphics.setColor(0,0,0)
    love.graphics.printf("lemme try!", 290, 355, 220, "center")
    
    
    love.graphics.setColor(1,1,1)





end










    

    
