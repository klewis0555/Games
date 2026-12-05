require "src.classes.circle"
require 'src.constants.colors'

Button = Circle:extend()

function Button:new(x, y, radius)
  self.color = GRAYPE
  Button.super.new(self, x, y, radius, 'fill', self.color)
  self.enabled = false
  self.highlighted = false
end

function Button:draw(x,y)
  if self.enabled then
    if self.highlighted then
      self.color = SINK
    else
      self.color = GRAVENDER
    end
  else
    self.color = GRAYPE
  end
  Button.super.draw(self)
end

return Button