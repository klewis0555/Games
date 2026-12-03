require "src.classes.circle"
require 'src.constants.colors'

PipShell = Circle:extend()

function PipShell:new(x, y, radius, mode)
  self.color = CRELLOW
  self.color_index = 0
  PipShell.super.new(self, x, y, radius, mode, self.color)
end

function PipShell:draw(x,y)
  PipShell.super.draw(self)
end

return PipShell