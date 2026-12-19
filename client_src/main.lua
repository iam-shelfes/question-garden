local socket = require("socket")
local userInfo = io.open("db_files/user_log_1.txt", "r")


local data = userInfo:read("*a")
local data = data:match("BatteryCharge=([^\r\n]+)")


-- Settings 
local client = socket.connect("0.0.0.0", 3000)
client:send(data)
client:close()