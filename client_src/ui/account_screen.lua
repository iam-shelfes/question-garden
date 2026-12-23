local center = require("tools/center_module")





-- OPTION ONE SCREEN
local function optionOne()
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
    center("═══════════════════════════════════════")
    center("✦•┈๑⋅⋯ ⋯⋅๑┈·✦")
    center("═══════════════════════════════════════")
    center("ᴄʀᴇᴀᴛᴇ ᴀɴ ᴀᴄᴄᴏᴜɴᴛ")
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
    center("Username                                                                      ")
    center("══════════════════════════════════════════════════════════════════════════════")
    center("")
    io.write("\27[1A\27" .. "7\27[1B") -- might have bugs 
    io.flush()
    center("══════════════════════════════════════════════════════════════════════════════")
    print()
    print()
end









-- FUNCTION SCREEN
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
center("═══════════════════════════════════════")
center("✦•┈๑⋅⋯ ⋯⋅๑┈·✦")
center("═══════════════════════════════════════")
center("ᴀᴄᴄᴏᴜɴᴛ ᴍᴀɴᴀɢᴇʀ")
center("")
center("1. ᴄʀᴇᴀᴛᴇ ᴀɴ ᴀᴄᴄᴏᴜɴᴛ")
center("2. ᴜꜱᴇ ᴀɴ ᴇxɪꜱᴛɪɴɢ ᴀᴄᴄᴏᴜɴᴛ")
center("3. ᴅᴇʟᴇᴛᴇ ᴀᴄᴄᴏᴜɴᴛ")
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




-- LOOP CONFIG
local keep = true
local keepOne = false
local text = ""
local border = "══════════════════════════════════════════════════════════════════════════════"


-- LOOP 0
while keep do
    os.execute("stty raw -echo")
    local input = io.read(1)
    os.execute("stty -raw echo")


    if input == "1" then
        print("1")
        keepOne = true
        keep = false
        optionOne()
    elseif input == "2" then
        print("2")
        keep = false
    elseif input == "3" then
        print("3")
        keep = false
    end
end


-- LOOP 1 (VC)
while keepOne do
    os.execute("stty raw -echo")
    local input = io.read(1)
    os.execute("stty -raw echo")

    if input == "\13" or input == "\10" then
        os.execute("clear")
        break
    elseif input == "\127" or input == "\8" then
        text = text:sub(1, -2)
        os.execute("clear")
    elseif input:byte() >= 32 and input:byte() ~= 127 then -- HAVE BUGS
        text = text .. input
    end

    local db = io.open("db/user_input.txt", "w")
    db:write(text)
    db:close()


    io.write("\27[3F")
    center(text .. string.rep(" ", math.max(0, 20 - #text)))  -- HAVE BUGS
    io.write("\27[2E")
    io.flush()
end


-- LOOP 2 (VC)
while keepOne do
    os.execute("stty raw -echo")
    local input = io.read(1)
    os.execute("stty -raw echo")

    if input == "\13" or input == "\10" then
        os.execute("clear")
        break
    elseif input == "\127" or input == "\8" then
        text = text:sub(1, -2)
        os.execute("clear")
    elseif input:byte() >= 32 and input:byte() ~= 127 then -- HAVE BUGS
        text = text .. input
    end

    local db = io.open("db/user_input.txt", "w")
    db:write(text)
    db:close()


    io.write("\27[3F")
    center(text .. string.rep(" ", math.max(0, 20 - #text)))  -- HAVE BUGS
    io.write("\27[2E")
    io.flush()
end