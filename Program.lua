-- LoneBooter — simple terminal launcher for PHP + MariaDB (Linux)
-- NOTE: run this in a real terminal, not from a GUI, so sudo can ask your password

-- 1. update & install packages
function UpdateAndInstall()
    print("Updating packages and installing php-cli, php-mysql, mariadb-server...")
    local Ok = os.execute("sudo apt update && sudo apt install php-cli php-mysql mariadb-server -y")
    if Ok then print("Done!") else print("Something failed, check the output above.") end
end

-- 2. open my.cnf for LAN access (you add the [mysqld] bind-address line manually)
function EditMyCnf()
    print("Add this at the very bottom of the file:")
    print("[mysqld] bind-address = 0.0.0.0")
    os.execute("sudo nano /etc/mysql/my.cnf")
end

-- 3. configure MariaDB (change bind-address 127.0.0.1 -> 0.0.0.0)
function ConfigureMariaDb()
    print("Find 'bind-address = 127.0.0.1' and change it to 'bind-address = 0.0.0.0'")
    os.execute("sudo nano /etc/mysql/mariadb.conf.d/50-server.cnf")
end

-- 4. restart database service
function RestartDatabase()
    os.execute("sudo systemctl restart mariadb")
end

-- 5. start PHP dev server (LAN-accessible)
function StartPHPServer()
    print("PHP server starting... press Ctrl+C to stop.")
    os.execute("php -S 0.0.0.0:8000")
end

-- 6. start database
function StartDatabase()
    os.execute("sudo systemctl start mariadb")
end

-- 7. stop database
function StopDatabase()
    os.execute("sudo systemctl stop mariadb")
end

-- 8. show your local IP for LAN testing
function ShowIpAddress()
    os.execute("hostname -I | awk '{print $1}'")
end

-- 9. Fix broken APT if needed.
function FixAPT()
    os.execute("apt --fix-broken instal")
    print("(the one that is NOT 127.0.0.1 is your LAN IP, e.g. 192.168.x.x)")
end


-- menu loop
function Main()
    while true do
        print("\n===== LoneBooter Menu =====")
        print("AI assisted by Lumo.")
        print("a1) Update & Install packages")
        print("a2) Edit my.cnf [LAN Access, so your other device can connect too.] ")
        print("a3) Configure MariaDB bind-address")
        print("a4) Restart database")
        print("1) Start PHP server")
        print("2) Start database")
        print("3) Stop database")
        print("4) Show my LAN IP")
        print("5) Fix broken APT (apt --fix-broken install)")
        print("0) Exit")
        io.write("Choose: ")
        local Choice = io.read()

        if Choice == "a1" then UpdateAndInstall()
        elseif Choice == "a2" then EditMyCnf()
        elseif Choice == "a3" then ConfigureMariaDb()
        elseif Choice == "a4" then RestartDatabase()
        elseif Choice == "1" then StartPHPServer()
        elseif Choice == "2" then StartDatabase()
        elseif Choice == "3" then StopDatabase()
        elseif Choice == "4" then ShowIpAddress()
        elseif Choice == "5" then FixAPT()
        elseif Choice == "0" then print("Bye!"); os.exit()
        else print("Invalid option!") end
    end
end

Main()