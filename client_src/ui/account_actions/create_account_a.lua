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
center("ᴄʀᴇᴀᴛᴇ ᴀɴ ᴀᴄᴄᴏᴜɴᴛ")
center("")
print()
print()
print()
print()
print()
print()
print()
print()
center("[Username]                                                                      ")
center("════════════════════════════════════════════════════════════════════════════════")
center("Hi")
center("════════════════════════════════════════════════════════════════════════════════")
print()
print()





os.execute("stty -icanon -echo -isig")

-- vb
local username = ""

while true do 

    -- control terminal
    io.write("\27[4A")
    io.write("\27[2K")
    io.write("\r")


    -- fallback
    if username == "" then
        center("Type your username.")
    else
        center(username)
    end


    io.write("\27[3B") 
    io.flush()

    
    -- control type
    local input = io.read(1)


    -- fallback (VC)
    if input == "\n" and username ~= "" then
        break
    elseif input == "\127" then
        username = username:sub(1, -2)
    elseif input == nil or input == "\3" then
        username = ""
        break
    elseif input:match("[%w_]") and #username < 30 then
        username = username .. input
    end
end


-- revert
os.execute("stty icanon echo isig")


-- save
if username ~= "" then
    local db = io.open("db/user_ids", "w")
    db:write("username_1=" .. username .. "\n")
    db:close()
end


-- loading screen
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
io.write("Loading ")

for i = 1, 5 do
    io.write(".")
    io.flush()
    os.execute("sleep 0.5")
end

print()
print()
print()
print()



-- OPEN (B)
dofile("ui/account_actions/create_account_b.lua")
