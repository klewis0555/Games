require "src.classes.button"
require "src.classes.pip"
require "src.classes.pip_shell"
require "src.constants.colors"
require "src.lib.utils"

--[[ TODO
- make a distance calculation function so to use for the following:
  - When dropping pips into shells, drop into the shell we are overlapping more with
  - if distance is short enough, don't need to return shell (flashing out and then back)
    - This could probably also help so the padded radius for returning pips isn't necessary
- Add button for guess checks
  - Button is not clickable when not all guesses are filled out
]]

function love.load()
  -- #pause variables
  pause = false
  pause_ready = true
  pause_cooldown = 1
  time_since_pause = 0
  -- /pause variables

  -- print(love.math.colorFromBytes(79, 74, 87))

  -- #pip variables
  pip_stacks = {}
  for i=1, #base_colors do
    table.insert(pip_stacks, Pip(i, 40, i*50, 20))
  end

  guess_stacks = {}
  for i=1, #base_colors do
    table.insert(guess_stacks, PipShell(140, i*50, 20, 'line'))
  end

  guess_button = Button(60, 400, 40)

  selected_pip = 0
  is_clicked = false
  drag_color_index = nil

  return_speed = 50
  returning_pips = {}
  -- /pip variables

  pattern = generate_pattern()
  print(unpack(pattern))
  last_guess = {}
  bulls = nil
  cows = nil
  win = false
end

function pause_game()
  if love.keyboard.isDown("space") and pause_ready then
    pause = not pause
    pause_ready = false
    time_since_pause = 0
  end
end

function update_pause_cooldown(dt)
  if not pause_ready then
    time_since_pause = time_since_pause + dt
  end

  if time_since_pause >= pause_cooldown then
    pause_ready = true
  end
end

function get_hovered_pip()
  for i, pip in ipairs(pip_stacks) do
    if pip:isMouseHovering() then
      return i
    end
  end
  
  return 0
end

function hover_pips()
  selected_pip = get_hovered_pip()
end

function are_pips_intersecting(p1, p2)
  dx = p2.x - p1.x
  dy = p2.y - p1.y
  dist_sq = dx^2 + dy^2
  min_d = math.abs(p1.radius - p2.radius)
  max_d = p1.radius + p2.radius + 5
  return min_d^2 <= dist_sq and dist_sq <= max_d^2
end

function generate_pattern()
  pattern = {}
  for i=1, #base_colors do
    table.insert(pattern, love.math.random(1,5))
  end

  return pattern
end

function check_guess()
  local pattern_copy = shallowCopy(pattern)
  local guesses = {}
  local bulls = 0
  local cows = 0

  for i=1, #base_colors do
    guesses[i] = guess_stacks[i].color_index
    last_guess[i] = guess_stacks[i].color_index
  end

  for i=1, #base_colors do
    if pattern_copy[i] == guesses[i] then
      bulls = bulls + 1
      pattern_copy[i] = nil
      guesses[i] = nil
    end
  end

  for i=1, #base_colors do
    if guesses[i] and contains(pattern_copy, guesses[i]) then
      cows = cows + 1
      pattern_copy[i] = nil
      guesses[i] = nil
    end
  end

  win = bulls == 5

  return bulls, cows
end

function set_guess(shell, color_index)
  shell.color_index = color_index
  shell.color = base_colors[color_index]
  shell.mode = 'fill'
end

function clear_guess(shell)
  shell.color_index = 0
  shell.color = CRELLOW
  shell.mode = 'line'
end

function clear_guesses()
  for i, shell in ipairs(guess_stacks) do
    clear_guess(shell)
  end
end

function love.keypressed(key, scancode, isrepeat)
  if key == "escape" then
    love.event.quit()
  end
end

function love.mousepressed(x, y, button, istouch, presses)
  if selected_pip ~= 0 then
    is_clicked = true
    drag_color_index = selected_pip
  elseif guess_button:isMouseHovering() then
    bulls, cows = check_guess()
    clear_guesses()
  else
    for i, shell in ipairs(guess_stacks) do
      if shell:isMouseHovering() and shell.color_index ~= 0 then
        clear_guess(shell)
        break
      end
    end
  end
end

function love.mousereleased(x, y, button, istouch, presses)
  if drag_color_index then
    if pip_stacks[drag_color_index]:isMouseHovering() then
      for i, shell in ipairs(guess_stacks) do
        if shell.color_index == 0 then
          set_guess(shell, drag_color_index)
          break
        end
      end
    else
      local returning_pip = Pip(drag_color_index, love.mouse.getX(), love.mouse.getY(), 20)
      intersected_pip_index = nil

      for i,v in ipairs(guess_stacks) do
        if are_pips_intersecting(guess_stacks[i], returning_pip) then
          intersected_pip_index = i
          break
        end
      end
      if intersected_pip_index then
        set_guess(guess_stacks[intersected_pip_index], drag_color_index)
        -- guess_stacks[intersected_pip_index].color_index = drag_color_index
        -- guess_stacks[intersected_pip_index].color = base_colors[drag_color_index]
        -- guess_stacks[intersected_pip_index].mode = 'fill'
      else
        table.insert(returning_pips, returning_pip)
      end
    end
  end
  is_clicked = false
  drag_color_index = nil
end

function love.update(dt)
  if not pause then
    -- setting selected pip
    hover_pips()
    for i, pip in ipairs(pip_stacks) do
      if i == selected_pip then
        pip.highlighted = true
      else
        pip.highlighted = false
      end
    end

    -- guess button logic
    if guess_button:isMouseHovering() then
      guess_button.highlighted = true
    else
      guess_button.highlighted = false
    end

    guess_ready = true
    for i, shell in ipairs(guess_stacks) do
      if shell.color_index == 0 then
        guess_ready = false
      end
    end
    guess_button.enabled = guess_ready

    -- return pips to stack
    for i, pip in ipairs(returning_pips) do
      local destination_pip = pip_stacks[pip.color_index]
      local angle = math.atan2((pip.y - destination_pip.y), (pip.x - destination_pip.x))
      pip.x = pip.x - (return_speed * math.cos(angle))
      pip.y = pip.y - (return_speed * math.sin(angle))

      if are_pips_intersecting(destination_pip, pip) then
        table.remove(returning_pips, i)
      end
    end
  end

  pause_game()
  update_pause_cooldown(dt)
  end

function love.draw()
  for i, pip in ipairs(pip_stacks) do
    pip:draw()
  end

  for i, shell in ipairs(guess_stacks) do
    shell:draw()
  end

  for i, pip in ipairs(returning_pips) do
    pip:draw()
  end

  for i, index in ipairs(last_guess) do
    love.graphics.setColor(base_colors[index])
    love.graphics.circle('fill', 240, i*25 + 25, 10)
  end

  guess_button:draw()

  if is_clicked then
    if drag_color_index then
      local cursor_pip = Pip(drag_color_index, love.mouse.getX(), love.mouse.getY(), 20)
      cursor_pip:draw()
    end
  end

  if bulls and cows then
    love.graphics.setColor(CRELLOW)
    if win then
      love.graphics.print("WIIIINNNNNN")
    else
      love.graphics.print(bulls.." bulls and "..cows.." cows")
    end
  end
end
