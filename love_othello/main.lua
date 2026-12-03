

function love.load()
  colors = require "colors"
  background = love.graphics.newImage("assets/greenfelt.jpg")
  love.graphics.setLineWidth(30)
  print(love.graphics.getDimensions())
end

function love.update(dt)
end

function love.draw()
  love.graphics.setColor(1,1,1)
  love.graphics.draw(background, 0, 0, 0, 0.5, 0.5)

  love.graphics.setColor(colors.brown)
  love.graphics.rectangle('line',10,10,100,100)
end
