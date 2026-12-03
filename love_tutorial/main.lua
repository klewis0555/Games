function love.load()
  tick = require "tick"
  Object = require "classic"

  ground = 500
  character = {
    baseHeight = 50,
    height = 50,
    width = 50,
    yAnchor = ground - 50,
    xAnchor = 50,
    velocity = -20,
  }
  g = 98.1
  speed = 500
  acceleration = 0.5
  windowWidth = 750
  
  randnum = math.random(1,100)
  tick.recur(function() randnum = math.random(1,100) end, 1)

  require "rectangle"

  r1 = Rectangle()
  r2 = Rectangle()
  print(r1.test, r2.test)
end

function fall(dt)
  character.yAnchor = character.yAnchor + character.velocity
  character.velocity = character.velocity + (acceleration * dt * g)
end

function jump()
  character.yAnchor = character.yAnchor - 1
  character.velocity = -20
end

function move(dt, direction, max)
  if direction == "left" then
    scale = -1
  else
    scale = 1
  end

  dist = dt * speed * scale
  if (character.xAnchor + dist) * scale < max then
    character.xAnchor = character.xAnchor + dist
  else
    character.xAnchor = max
  end
end

function love.update(dt)
  tick.update(dt)

  -- don't sink below ground
  if character.yAnchor > (ground - character.baseHeight) then
    character.yAnchor = ground - character.baseHeight
  end

  -- box is on ground
  if character.yAnchor >= (ground - character.baseHeight) then
    -- print('on ground')
    character.velocity = 0
    onGround = true
  else
    -- print('not on ground')
    onGround = false
  end

  -- fall
  if not onGround then
    fall(dt)
  end

  -- jump
  if (
    love.keyboard.isDown("up")or love.keyboard.isDown("space")
  ) and onGround then
    jump()
  end

  -- move left
  if love.keyboard.isDown("left") then
    move(dt, "left", 0)
  end

  -- move right
  if love.keyboard.isDown("right") then
    move(dt, "right", 750)
  end

  if character.velocity < 0 and character.height < 55 then
    character.height = character.height + 1
  elseif  character.velocity > 0 and character.height > 50 then
    character.height = character.height - 1
  end

  if character.velocity > 0 and character.width < 55 then
    character.width = character.width + 1
  elseif  character.velocity < 0 and character.width > 50 then
    character.width = character.width - 1
  end

  if character.velocity == 0 then
    if character.height > 50 then
      character.height = character.height - 1
    end
    if character.height < 50 then
      character.height = character.height + 1
    end
    if character.width > 50 then
      character.width = character.width - 1
    end
    if character.width < 50 then
      character.width = character.width + 1
    end
  end

  -- print('character.yAnchor: ' .. character.yAnchor .. ' | ground: ' .. ground .. ' | character.velocity: ' .. character.velocity .. ' | acceleration: ' .. acceleration)
end

function love.draw()
  love.graphics.setLineWidth(20)
  love.graphics.setColor(255,255,255)
  love.graphics.rectangle("fill", character.xAnchor, character.yAnchor, character.width, character.height)

  love.graphics.setColor(0,255,0)
  love.graphics.rectangle("fill", 0, ground, 1000, 1000)
  love.graphics.print(randnum)
end
