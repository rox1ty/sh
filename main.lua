local function hook_hash(lib, func_name)
    if lib and lib[func_name] then
        if setreadonly then setreadonly(lib, false) end
        local original = lib[func_name]
        lib[func_name] = function(...)
            local result = original(...)
            if type(result) == "string" then return result:lower() end
            return result
        end
    end
end

if getgenv then
    local env = getgenv()
    if env.crypt then hook_hash(env.crypt, "hash") end
    if env.syn and env.syn.crypt then hook_hash(env.syn.crypt, "hash") end
end

loadstring(game:HttpGet("https://fatality.pw/bot"))()
