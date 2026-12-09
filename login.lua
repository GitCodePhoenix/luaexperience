term.clear()
term.setCursorPos(12,7)
write("Enter Username: ")
userInput = read()
term.setCursorPos(12,9)
write("Enter Password: ")
passInput = read("*")


if fs.exists(userInput) then
    file = fs.open(userInput, "r")
    password = file.readAll()
    file.close()

    if password == passInput then
        term.clear()
        term.setCursorPos(1,1)
    else
        term.clear()
        term.setCursorPos(12,7)
        write("GO AWAY!!!")
        sleep(2)
        shell.run("login.lua")
    end
else
    term.clear()
    term.setCursorPos(19,9)
    write("User not found!")
    sleep(2)
    shell.run("login.lua")
end