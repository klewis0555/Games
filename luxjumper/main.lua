function love.load()
  ground = 500
  baseHeight = 50
  height = 50
  width = 50
  yAnchor = ground - height
  xAnchor = 50
  velocity = -20
  acceleration = 0.5
  onGround = true
  windowWidth = 750
  fruits = {"apple", "banana"}
  table.insert(fruits, "pear")
end

function love.update(dt)
  -- don't sink below ground
  if yAnchor > (ground - baseHeight) then
    yAnchor = ground - baseHeight
  end

  -- box is on ground
  if yAnchor >= (ground - baseHeight) then
    print('on ground')
    velocity = 0
    onGround = true
  else
    print('not on ground')
    onGround = false
  end

  -- fall
  if not onGround then
    yAnchor = yAnchor + velocity
    velocity = velocity + (acceleration * dt * 100)
  end

  -- jump
  if (love.keyboard.isDown("up") or love.keyboard.isDown("space")) and onGround then
    print('button pressed')
    yAnchor = yAnchor - 1
    velocity = -20
  end

  -- move left
  if love.keyboard.isDown("left") then
    dist = 500 * dt
    if (xAnchor - dist) > 0 then
      xAnchor = xAnchor - dist
    else
      xAnchor = 0
    end
  end

  -- move right
  if love.keyboard.isDown("right") then
    dist = 500 * dt
    if (xAnchor + dist) < windowWidth then
      xAnchor = xAnchor + dist
    else
      xanchor = windowWidth
    end
  end

  if velocity < 0 and height < 55 then
    height = height + 1

  elseif  velocity > 0 and height > 50 then
    height = height - 1
  end

  if velocity > 0 and width < 55 then
    width = width + 1
  elseif  velocity < 0 and width > 50 then
    width = width - 1
  end

  print('yAnchor: ' .. yAnchor .. ' | ground: ' .. ground .. ' | velocity: ' .. velocity .. ' | acceleration: ' .. acceleration)
end

function love.draw()
  love.graphics.setLineWidth(20)
  love.graphics.setColor(255,255,255)
  love.graphics.rectangle("fill", xAnchor, yAnchor, width, height)

  love.graphics.setColor(0,255,0)
  love.graphics.rectangle("fill", 0, ground, 1000, 1000)

  love.graphics.print(fruits[1])
end
