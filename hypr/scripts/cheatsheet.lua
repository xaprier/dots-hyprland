#!/usr/bin/env lua

local source = arg and arg[0] or ""
local root = source:gsub("/scripts/cheatsheet%.lua$", "")
if root ~= "" then
    package.path = root .. "/?.lua;" .. root .. "/?/init.lua;" .. package.path
end

local build_registry = require("config.keybinds_registry")
local registry = build_registry(require("config.functions"), require("config.variables"))

local function pad(text, width)
    local gap = width - #text
    if gap < 0 then
        gap = 0
    end

    return text .. string.rep(" ", gap)
end

local function render_section(section)
    local width = 0
    for _, item in ipairs(section.items) do
        if #item.keys > width then
            width = #item.keys
        end
    end

    local lines = { section.title }
    for _, item in ipairs(section.items) do
        lines[#lines + 1] = string.format("  %s  %s", pad(item.keys, width), item.description)
    end

    return table.concat(lines, "\n")
end

local output = { }

for _, section in ipairs(registry.sections) do
  output[#output + 1] = render_section(section)
  output[#output + 1] = ""
end

io.write(table.concat(output, "\n"))
io.write("\n")