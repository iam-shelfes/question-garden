local socket = require("socket")

-- Settings
local server = socket.bind("0.0.0.0", 3000)

while true do
    os.execute("clear")
    print("waiting!")
    local client = server:accept()
    os.execute("clear")
    local line = client:receive("*a")

    local data = io.open("db_files/server_collection.txt", "w")
    data:write(tostring(line))
    data:close()

    client:close()
end

server:close()
