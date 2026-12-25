local Player = {}

function Player:new(world, x, y, z)
    local instance = {}
    setmetatable(instance, self)
    self.__index = self

    instance.collider = world:newCollider(x, y, z)

    return instance
end

function Player:update(dt)
    print("player")
end

return Player
