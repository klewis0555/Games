require "src.classes.circle"
require 'src.constants.colors'

Pip = Circle:extend()

function Pip:new(color_index, x, y, radius, mode)
  self.color_index = color_index
  local color = base_colors[self.color_index]
  Pip.super.new(self, x, y, radius, mode, color)
  self.highlighted = false
end

function Pip:draw(x,y)
  Pip.super.draw(self)
  if self.highlighted then
    love.graphics.setColor(CRELLOW)
    love.graphics.circle('line', x_coord, y_coord, self.radius + 5)
  end
end

function Pip:onMouseHover()
  if self:isMouseHovering() then
    self.highlighted = true
  else
    self.highlighted = false
  end
end


return Pip