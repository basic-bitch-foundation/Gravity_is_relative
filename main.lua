local x = 200                                                                                                                                                                          
local y = 300
local radius = 8
local radius_y = 110
local velocity_y = 0
local gravity = 1000*6

local floorY = 580

local velocity_x = 0 
local speed = 300
local ceilingY = 0
local gravity_flip = false
local camera_x = 0
local timer = 0
local bg

local sprites= {}
local frame = 1
local anim_timer = 3
local anim_speed = 1/8
local sprite_y = 1.7


local pillars = {}
local pillar_width = 40
local pillar_gap = 1000
local min_gap = 300
local max_gap= 600
local min_height = 60 
local max_height = 240





require("menu")
require("potion")
require("inv")

require("gravity_booster")
require("slow")
require("stat")

require("spawn")


require("announce")



local play = false
local game_over = false







local coins = {}
local coin_radius = 10
local coin_count = 0



function love.load()
    sounds= {
        jump = love.audio.newSource("jump.wav","static"),
        perk_coll = love.audio.newSource("perk_coll.wav","static"),
        struck = love.audio.newSource("struck.wav","static")
    }

    function pillar()
        local height= math.random(min_height , max_height)
        local pillar_y
        local side = math.random(1,2)

        if side ==1 then
            pillar_y = floorY- height
        else 
            pillar_y = ceilingY +20
        end
        table.insert(pillars, {
            x = pillar_gap, y = pillar_y, height = height
        })

        local gap = math.random(min_gap, max_gap)
        local coin_y
        if math.random(1,2) ==1 then
            coin_y = floorY - radius_y
        else 
            coin_y = ceilingY +20  +radius_y
        end
        for i = 1 ,3 do 
            table.insert(coins, {
                x = pillar_gap +pillar_width + gap* i/4, y = coin_y

            })
        end
        pillar_gap = pillar_gap +pillar_width + gap
    end
        
    for i = 1, 7 do
        sprites[i] = love.graphics.newImage(i..".png")
    end
    bg = love.graphics.newImage("bg.png")
    love.graphics.setNewFont(24)
    gameover =love.graphics.newImage("gameover.png")
    canvas = love.graphics.newCanvas()


    spawn_rst()
    
    
    
    
   
end


function love.update(dt)
    if ann_timer(dt) then
        return
    end

    
    
    if play == false or game_over == true then
        return
    end
    

    anim_timer =  anim_timer+dt
    if anim_timer >= anim_speed then 
        frame = (frame %7) +1
        anim_timer = anim_timer -anim_speed
    end
    x = x + velocity_x*dt
    camera_x = x- 200
    while pillar_gap < camera_x + love.graphics.getWidth() + 600 do 
        pillar()
    end
    for i = #pillars, 1, -1 do 
        if pillars[i].x + pillar_width < camera_x then
            table.remove(pillars,i)
        end
    end
    timer = timer + dt

    

    if gravity_flip == false then
        velocity_y = velocity_y + gravity*gb_mul()*dt
        sprite_y =1.7

    elseif gravity_flip == true then
        velocity_y = velocity_y -gravity*gb_mul()*dt
        sprite_y = -1.7
    end

 

    
    

    

    


    if timer >= 3 then
        velocity_x = speed *1.9  ^((timer-3)/60) * slow_mul()
    end


   
            
    y = y + velocity_y*dt


    

    if y + radius_y >= floorY then 
        y = floorY-radius_y
        velocity_y = 0
        
    end
    
    if y-radius_y <= ceilingY + 20 then
        y = ceilingY + radius_y+ 20
        velocity_y = 0
        
    end
    for i, pillar in ipairs(pillars) do 
        if inv_on()==false and x + radius > pillar.x and x-  radius < pillar.x + pillar_width and y+ radius_y > pillar.y and 
        y- radius_y < pillar.y + pillar.height then
            game_over = true
            sounds.struck:play()
            return
        end
        
    end
    
    
    
    
    
    
    
    
    
    potion_timer(dt)
    
    potion_coin(coins,x,y,velocity_x,velocity_y,dt)

    inv_timer(dt)
    

    gb_timer(dt)
    
    
    slow_timer(dt)
    
    spawn(timer,x,camera_x,pillars,pillar_width)
    if potion_collect(x,y,radius,radius_y) then
        return 
    end
    if inv_collect(x,y,radius,radius_y) then 
        return
    end
    if slow_collect(x,y,radius,radius_y) then
        return 
    end
    if gb_collect(x,y,radius,radius_y) then 

        return 

    end



    
    
    
    
    
    
    for i = #coins, 1, -1 do
        local coin = coins[i]
        local dx = x - coin.x 
        local dy = y - coin.y 
        local distance = math.sqrt(dx*dx + dy*dy)
        if  (coin.attracted and distance <= 5) or (not coin.attracted and distance <= radius + coin_radius)then
            coin_count = coin_count +1 
            table.remove(coins, i)
             

        elseif coin.x + coin_radius < camera_x then
            table.remove(coins,i)
        end
    end


        
    
   

    


end


function love.keypressed(key)
    if ann_on()then
        return 

    end
    if key == "space" then
        if game_over == true then
            restart()
        elseif play == true then
            gravity_flip = not gravity_flip
            sounds.jump:stop()
            sounds.jump:seek(0.05)
            sounds.jump:play()
        end
    end

    if ann_on() then
        return
    end
end



function love.draw()
    if play == false then
        menu_draw()
        return
    end
    if game_over == true then 
        love.graphics.setCanvas(canvas)
        love.graphics.clear()
    end

 

    local width = love.graphics.getWidth()
    local height = love.graphics.getHeight()
    local sx = width/ bg:getWidth()
    local sy = height/  bg:getHeight()
    local bgx = -(camera_x%width)

   
    love.graphics.setColor(1,1,1)
    love.graphics.draw(bg,bgx ,0 ,0, sx, sy)
    love.graphics.draw(bg, bgx+width,0,0,sx,sy)
    love.graphics.push()



    love.graphics.translate(-camera_x,0)
    love.graphics.setColor(0.2, 0.8, 0.2)
    love.graphics.rectangle("fill", camera_x, floorY, love.graphics.getWidth()*2, 20)
    love.graphics.setColor(0.2, 0.8, 0.2)
    love.graphics.rectangle("fill", camera_x, ceilingY, love.graphics.getWidth()*2, 20)
    
    
    
    for i, pillar in ipairs(pillars) do
        love.graphics.rectangle("fill", pillar.x, pillar.y, pillar_width, pillar.height)
    end
    love.graphics.setColor(1,0.84,0)

    
    
    
    
    for i, coin in ipairs(coins)do 
        love.graphics.circle("fill", coin.x, coin.y, coin_radius)
    end
    

    
    
    
    
    
    
    potion_draw()
    inv_draw()
    gb_draw()
    slow_draw()






    love.graphics.setColor(1,1,1)
    love.graphics.draw(sprites[frame], x, y,0,1.7,sprite_y,sprites[frame]:getWidth()/2 , sprites[frame ]:getHeight()/2 )
    love.graphics.pop()





    
    

    
    potion_bar()
    inv_bar()
    gb_bar()

    slow_bar()
    


    
    




    love.graphics.setColor(1,0.84,0)
    love.graphics.print("coins:"..coin_count, 2,35)
    love.graphics.setColor(1,1,1)
    ann_draw()

    if game_over == true then 
        love.graphics.setCanvas()


        
        


        stat_draw(timer,coin_count,gameover)
        
        
        
    end

end 
function restart()
            x = 200 
            y=300
            velocity_x = 0
            velocity_y = 0
            gravity_flip=false
            camera_x=0
            timer=0
            frame=1
            anim_timer= 0
            sprite_y = 1.7
            pillars= {}
            coins = {}
            pillar_gap = 1000
            coin_count =0
            
            game_over = false
            coin_reset()

            inv_reset()
            gb_reset()
            slow_reset()
            stat_reset()
            spawn_rst()
            ann_reset()


end
function love.mousepressed(mx,my,button)
    

    if play== false and button ==1 and mx >= 370 and mx <= 430 and my >= 260 and my <= 340 then
        play = true
    end

    if game_over == true and button == 1 then 
        if mx >= 290 and mx <= 510 and my >= 345 and my <= 395 then
            restart()
            



            



            

            
        end
    end



end
