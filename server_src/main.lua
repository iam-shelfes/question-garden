local socket = require("socket")


-- CLIENT CONNECT
local server = socket.bind("0.0.0.0", 3000)

while true do
    local client = server:accept()
    local userTK = client:receive("*l")
end
