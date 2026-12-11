local potion
local inv
local gb
local slow
local last

function spawn_rst()
    potion = math.random(8,20)
    inv = math.random(15,30)
    gb = math.random(25,40)
    slow = math.random(40,60)
    last = 0

end




function spawn(timer,x,camera_x,pillars,pillar_width)
    for i = 1, #pillars - 1 do
        local px = (pillars[i].x + pillar_width + pillars[i+1].x)/ 2
        if  px > camera_x + love.graphics.getWidth()  and px > last then 
            if timer >= potion and potion_spawn(px,camera_x) then
                potion = timer + math.random(8,20)

            elseif timer >= inv and inv_spawn(px,camera_x) then
                inv = timer + math.random(15,30)

            elseif timer >= gb and gb_spawn(px,camera_x) then
                gb = timer + math.random(25,40)

            elseif timer >= slow and slow_spawn(px,camera_x) then
                slow = timer + math.random(40,60)
            else
                return
            end
            last = px 
            return
        
        end
    end
end





