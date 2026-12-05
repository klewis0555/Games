function contains(table, element)
  for i=1, #table do
    if table[i] == element then
      return i
    end
  end

  return false
end

function shallowCopy(original)
  local copy = {}
  for key, value in pairs(original) do
      copy[key] = value
  end

  return copy
end
