local userInfo = io.open("db_files/user_log_1.txt", "r")

if userInfo then
    local data = userInfo:read("*a")

    print(data:match("kutta=([^\r\n]+)"))
    userInfo:close()
end
