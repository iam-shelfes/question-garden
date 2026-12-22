local center = require("tools/center_module")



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
center("ᴍᴀɪɴ ᴍᴇɴᴜ")
center("")
center("1. ᴄʀᴇᴀᴛᴇ ᴀ ᴀᴄᴄᴏᴜɴᴛ")
center("2. ᴘʀᴇᴠɪᴏᴜꜱʟʏ ᴜꜱᴇᴅ ᴀᴄᴄᴏᴜɴᴛ")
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


-- CHECK THE INPUT
local function input_checker()
    os.execute("stty raw -echo")
    local input = io.read(1)
    os.execute("stty -raw echo")
    return input
end


-- LOOP
local keep = true
while keep do 
    local input = input_checker()
    if input == "1" then
        print("1")
        keep = false 
    elseif input == "2" then
        print("2")
        keep = false
    elseif input == "3" then
        print("3")
        keep = false
    end
end

-- will continue