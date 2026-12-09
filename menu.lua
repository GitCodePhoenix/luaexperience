function saveAccount(user, pass)
    local file = fs.open(user..".txt", "w")
    file.write(pass)
    file.close()
end

function loadAccount(user)
    if not fs.exists(user..".txt") then
        return nil
    end
    local file = fs.open(user..".txt","r")
    local password = file.readAll()
    file.close()
    return password
end

function listUsers()
    term.clear()
    term.setCursorPos(1,1)
    local files = fs.list("/")
    print("registered Accounts:")
    for _, file in ipairs(files) do
        if file:match("%.txt$") then
            print(" - ".. file:gsub("%.txt$", ""))
        end
    end
    print("\nPress any key to return!")
    os.pullEvent("key")
end

function adminDashboard()
    term.clear()
    term.setCursorPos(1,1)
    print("== Admin dashboard ==")
    print("[1] View all users")
    print("[2] Delete user Account")
    print("[3] Change user Password")
    print("[4] Logout")
    write("\nSelect an option: ")

    local choice = read()
    if choice == "1" then
        listUsers()
    elseif choice == "2" then
        deleteAccount()
    elseif choice == "3" then
        deletePassword()
    elseif choice == "4" then
        return
    else
        print("Invalid choice!")
        adminDashboard()
    end
    
end

function isAdmin(user)
    if not fs.exists("admin.txt") then return false end
    
    local file = fs.open("admin.txt","r")
    local adminUser = file.readLine()
    file.close()

    return user == adminUser
end

function isFirstAccount()
    local files = fs.list("/")
    local count = 0
    for _, file in ipairs(files) do
        if file:match("%.txt$") and file ~= "admin.txt" then
            count = count + 1
        end
    end
    return count == 0
end

function register()
    term.clear()
    term.setCursorPos(1,1)
    write("Enter Username: ")
    local user = read()
    if fs.exists(user..".txt") then
        print("That account already exists!")
        sleep(2)
        return
    end

    local first = isFirstAccount()

    write("Enter password: ")
    local pass = read("*")

    if #pass == nil or #pass < 5 then
        print("Password must be at least 5 characters!")
    elseif #user < 3 then
        print("Username must be at least 3 characters!")
    else
        saveAccount(user, pass)
        print("Account created successfully")
        if first then
            local file = fs.open("admin.txt","w")
            file.writeLine(user)
            file.close()
            print("User: "..user.." has been set as admin!")
        end
    end
    
    sleep(2)
end

function login()
    term.clear()
    term.setCursorPos(1,1)
    write("Enter Username: ")
    local user = read()
    write("Enter password: ")
    local pass = read("*")

    storedPassword = loadAccount(user)
    if password == nil then
        print("Account does not exist!")
    elseif storedPassword == pass then
        if isAdmin(user) then
            print("Login successful! Welcome, "..user)
            sleep(2)
            return true
        end
    else
        print("Incorrect Password")
    end

    sleep(2)
    return false
end

function menu()
    while true do
        term.clear()
        term.setCursorPos(1,1)
        print("== Account system ==")
        print("[1] Login")
        print("[2] Register")
        print("[3] Quit")
        write("\nSelect an option: ")

        local choice = read()

        if choice == "1" then
            if not login() then
                break
            end
        elseif choice == "2" then
            register()
        elseif choice == "3" then
            term.clear()
            term.setCursorPos(1,1)
            break
        else
            print("Invalid choice!")
            sleep(2)
            shell.run("menu.lua")
        end
    end
end


menu()