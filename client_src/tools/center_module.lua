

-- THIS SECTION OF THE CODE IS VIBECODED AND DOESNT FALL UNDER CODE HOURS.
-- IT HELPS TO CENTER TEXT


local function get_cols()
  local p = io.popen("stty size 2>/dev/null")
  if p then
    local out = p:read("*a")
    p:close()
    local cols = out and out:match("^%d+%s+(%d+)")
    if cols then return tonumber(cols) end
  end
  return tonumber(os.getenv("COLUMNS")) or 80
end

local function utf8_len(s)
  if utf8 and utf8.len then
    local n = utf8.len(s)
    if n then return n end
  end
  local _, count = s:gsub("[^\128-\191]", "")
  return count
end

return function(s, w)
  s = tostring(s)
  local plain = s:gsub("\27%[[0-9;]*[A-Za-z]", "")
  local width = w or get_cols()
  local pad = math.floor((width - utf8_len(plain)) / 2)
  if pad < 0 then pad = 0 end
  print(string.rep(" ", pad) .. s)
end