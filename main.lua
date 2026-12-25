local world = lovr.physics.newWorld()
local Player = require("Player")

function lovr.load()
    player = Player:new(world)
end

function lovr.update(dt)
    print("updating : ", player.collider:getPosition())
    world:update(dt)
end

local pitch, yaw, mouseX, mouseY = nil, nil, nil, nil

-- camera movements are overwritten to follow Player
function lovr.simulate(dt)
    -- stop mouse from moving
    lovr.system.setMouseMode("relative")
    -- camera rotations
    if not pitch or not yaw then
        pitch, yaw = quaternion(lovr.headset.getOrientation()):toeuler()
        mouseX, mouseY = lovr.system.getMousePosition()
    end
    local lastX, lastY = mouseX, mouseY
    mouseX, mouseY = lovr.system.getMousePosition()
    local dmx, dmy = mouseX - lastX, mouseY - lastY
    pitch, yaw = pitch - dmy*0.005, yaw - dmx*0.005
    local orientation = quaternion(yaw, 0, 1, 0)*quaternion(pitch, 1, 0, 0)
    lovr.headset.setOrientation("head", orientation)
end

function lovr.draw(pass)
    pass:cube(0, 1.7, -1, .5, 0, 0, 1, 0, 'line')
end
