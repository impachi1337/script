script_name("Auto Update")

local version = "1.0.0"
local update_url_version = ""
local update_url_script = ""
require ("requests")

local script_path = thisScript().script_path

function download(url, path)
    local f = io.open(path, "wb")
    local res = http.request(url)

    if res then
        f:write(res)
        f:close()
        return true
    end
    
    return fasle
end

function check_update()
    local res = http.request(update_url_version)
    
    if res and res:gsub("%s+", "") ~= version then
        sampAddChatMessage("??????? ????? ??????, ??????????!", -1)
        download(update_url_script, script_path)
        sampAddChatMessage("?????????, ??????????????!", -1)
        thisScript():reload()
    else
        sampAddChatMessage("??????????? ????????? ??????.", -1)
    end
end

function main()
    repeat wait(0) until isSampAvailble()

    sampAddChatMessage("????????.")
    check_update()

    while true do
        wait(0)
    end
end