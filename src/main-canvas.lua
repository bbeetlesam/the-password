local Canvas = require("src.canvas")

local mainCanvas = {}

function mainCanvas:fitToScreen()
    local canvasW, canvasH = self.canvas:getSize("main")
    local windowW, windowH = love.graphics.getDimensions()

    self.scale = math.min(windowW / canvasW, windowH / canvasH)

    self.offsetX = (windowW / self.scale - canvasW) / 2
    self.offsetY = (windowH / self.scale - canvasH) / 2

    self.canvas:scale("main", self.scale, self.scale)
    self.canvas:translate("main", self.offsetX, self.offsetY)
end

function mainCanvas:load()
    self.canvas = Canvas:new()
    self.canvas:addNew("main", 1280, 720, {})

    self:fitToScreen()
end

function mainCanvas:update(dt)
end

function mainCanvas:draw()
    love.graphics.clear(0, 0, 0)
    self.canvas:drawTo("main", function ()
        love.graphics.clear(1, 1, 1)
        love.graphics.setColor(1, 0, 0)
    end)

    self.canvas:drawAll({"main"})
end

function mainCanvas:resize(_, _)
    self:fitToScreen()
end

function mainCanvas:mousepressed(x, y, button, _, presses)
end

function mainCanvas:keypressed(key, isrepeat)
end

-- for external uses
function mainCanvas:getMainCanvas()
    return self.canvas
end

function mainCanvas:getMousePos(x, y)
    local mx, my = x or love.mouse.getX(), y or love.mouse.getY()
    local scaledX = (mx / self.scale) - self.offsetX
    local scaledY = (my / self.scale) - self.offsetY
    return scaledX, scaledY
end

return mainCanvas