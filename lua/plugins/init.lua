local lua_path = os.getenv("CONFIG_ROOT") .. "/lua"
local plugin_dir = lua_path .. "/plugins"

local plugin_files = vim.fn.split(vim.fn.globpath(plugin_dir, "**/*.lua"), "\n")

for _, file in ipairs(plugin_files) do
    local module_path = file:sub(#lua_path + 2):gsub("%.lua$", ""):gsub("/", ".")

    if not module_path:match("%.init$") and module_path ~= "plugins" then
        local status_ok, module_content = pcall(require, module_path)
        
        if not status_ok then
            vim.notify("Error Loading" .. module_path .. ": " .. module_content, vim.log.levels.ERROR)
        end
    end
end
