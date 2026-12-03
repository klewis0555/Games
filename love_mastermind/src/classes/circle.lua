Object = require "src.lib.classic"
require 'src.constants.colors'

Circle = Object:extend()

function Circle:new(x, y, radius, mode, color)
  self.x = x
  self.y = y
  self.radius = radius
  self.mode = mode or 'fill'
  self.color = color
end

function Circle:draw(x,y)
  x_coord = x or self.x
  y_coord = y or self.y
  love.graphics.setColor(self.color)
  love.graphics.circle(self.mode, x_coord, y_coord, self.radius)
end

function Circle:isMouseHovering()
  local mouseX, mouseY = love.mouse.getPosition()
  local dx = mouseX - self.x
  local dy = mouseY - self.y
  return (dx * dx + dy * dy) <= (self.radius * self.radius)
end

return Circle