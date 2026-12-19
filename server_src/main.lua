local socket = require("socket")


-- Settings
local server = socket.bind("0.0.0.0", 3000)
os.execute("clear")
print("waiting!")
local client = server:accept()
os.execute("clear")
local line = client:receive("*a")


print(line)
client:close()
server:close()
