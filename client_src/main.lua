local socket = require("socket")
local userInfo = io.open("db_files/user_log_1.txt", "r")

local data = userInfo:read("*a")
userInfo:close()

-- Settings
local client = socket.connect("127.0.0.1", 3000)
client:send(data)
client:close()