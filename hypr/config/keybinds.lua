local build_registry = require("config.keybinds_registry")
local registry = build_registry(require("config.functions"), require("config.variables"))

local function copy_options(options)
    local result = {}

    for key, value in pairs(options or {}) do
        result[key] = value
    end

    return result
end

for _, section in ipairs(registry.sections) do
    if section.submap then
        hl.define_submap(section.submap, function()
            for _, item in ipairs(section.items) do
                local options = copy_options(item.options)
                options.description = item.description

                hl.bind(item.keys, item.action(), options)
            end
        end)
    else
        for _, item in ipairs(section.items) do
            local options = copy_options(item.options)
            options.description = item.description

            hl.bind(item.keys, item.action(), options)
        end
    end
end