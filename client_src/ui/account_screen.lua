local center = require("tools/center_module")
os.execute("clear")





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


