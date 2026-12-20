local socket = require("socket")
local db = io.open("db/user_token.txt", "r")
local userTK = db:read("*a")
db:close()



-- idk
userTK = userTK:gsub("%s+$", "")



-- SERVER CONNECT
local client = socket.connect("127.0.0.1", 3000)

if not client then
    print("Failed to reach the server.")
    os.exit(1)
end


-- USER INPUT
print("Enter your poll question:")
local question = io.read()



-- SEND DATA
client:send(userTK .. "\n")

local callback = client:receive("*l")

if callback ~= "VALID ACCOUNT" then
    print("Account is invalid or suspended.")
    client:close()
    os.exit(1)
end

client:send(question .. "\n")
client:close()
