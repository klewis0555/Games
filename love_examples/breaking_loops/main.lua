function love.load()
  dots = {}
  for i = 1,100 do
    dots[i] = {}
    for j=1,100 do
      dots[i][j] = 1
    end
  end
end

function love.keypressed(key, scancode, isrepeat)
  if key == "escape" then
    love.event.quit()
  end
end

function love.update(dt)  
  --[[
    break condition must be scoped to be set outside of the first loop
    if it is scoped to reset inside of loop, we update entire columns at
    a time (we break out of the y value loop but not the x value loop)
  --]]
  breakcondition = false
  for i,val1 in ipairs(dots) do
    for j,val2 in ipairs(val1) do
      if val2 == 1 then
        dots[i][j] = 0
        breakcondition = true
        break
      end
      if breakcondition == true then
        break
      end
    end
  end
end

function love.draw()
  for i,val1 in ipairs(dots) do
    for j,val2 in ipairs(val1) do
      if val2 == 1 then
        love.graphics.circle('fill', i*5, j*5, 2)
      end
    end
  end
end
