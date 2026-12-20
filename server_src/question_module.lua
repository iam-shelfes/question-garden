local socket = require("socket")


-- CLIENT CONNECT
local server = socket.bind("0.0.0.0", 3000)


-- SERVER LOOP
while true do
    local client = server:accept()
    local userTK = client:receive("*l")

    local db = io.open("db/user_list.txt", "r")
    local list = db:read("*a")
    db:close()


    -- CHECKER
    if userTK and ("\n" .. list .. "\n"):find("\n" .. userTK .. "\n", 1, true) then
        client:send("VALID ACCOUNT\n")
        local question = client:receive("*l")
        print(question)
    else
        client:send("INVALID ACCOUNT\n")
    end

    client:close()
end
