local center = require("tools/center_module")
local socket = require("socket")

os.execute("clear")
print()
print()
print()
print()
print()
center("   ____                  __  _           ")
center("  / __ \\__  _____  _____/ /_(_)___  ____ ")
center(" / / / / / / / _ \\/ ___/ __/ / __ \\/ __ \\")
center("/ /_/ / /_/ /  __(__  ) /_/ / /_/ / / / /")
center("\\___\\_\\__,_/\\___/____/\\__/_/\\____/_/ /_/ ")
center("   ______               __               ")
center("  / ____/___ __________/ /__  _________  ")
center(" / / __/ __ `/ ___/ __  / _ \\/ ___/ __ \\ ")
center("/ /_/ / /_/ / /  / /_/ /  __/ /  / / / / ")
center("\\____/\\__,_/_/   \\__,_/\\___/_/  /_/ /_/  ")
print()
print()
center("☆  WELCOME  ☆")
print()

-- LOOP(VC)
for i = 1, 4 do
  if i > 1 then io.write("\27[1A\27[2K") end
  center(string.rep(". ", i))
  socket.sleep(1.5)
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
print()
os.execute("clear")