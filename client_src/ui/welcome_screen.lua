local center = require("tools/center_module")
local socket = require("socket")

os.execute("clear")
print()
print()
print()
print()
print()
print()
print()
print()
print()
print()


center("☆  WELCOME  ☆")
center("")

-- LOOP(VC)
for i = 1, 4 do
  if i > 1 then io.write("\27[1A\27[2K") end
  center(string.rep(". ", i))
  socket.sleep(1)
end

for i = 1, 2 do
    socket.sleep(1)
end


print()
print()
print()
print()
print()
print()
print()
print()
print()
print()
os.execute("clear")