---@class Intro : Act
local act = {}

function act:load()
    self.width = 1280
    self.height = 720
end

function act:update(dt)
end

function act:draw()
    love.graphics.setColor(0, 0, 0)
    love.graphics.printf("This is the intro act.", 0, self.height / 2 - 10, self.width, "center")
    love.graphics.setColor(1, 1, 1)
end

function act:keypressed(key, isrepeat)
end

function act:mousepressed(x, y, button, _, presses)
end

function act:resize(w, h)
end

return act