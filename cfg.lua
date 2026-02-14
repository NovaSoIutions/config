do
    local folder_path = "juju recode/configs"
    local config_name = "rage.cfg"
    local full_path = folder_path .. "/" .. config_name
    local config_url = "https://raw.githubusercontent.com/NovaSoIutions/config/refs/heads/main/rage.cfg"

    -- Ensure directories exist
    if makefolder then
        if not isfolder("juju recode") then 
            makefolder("juju recode") 
        end
        if not isfolder(folder_path) then 
            makefolder(folder_path) 
        end
    end

    -- Download file if missing
    if not isfile(full_path) then
        local success, content = pcall(function()
            return game:HttpGet(config_url)
        end)
        
        if success and content then
            writefile(full_path, content)
        end
    end
end
