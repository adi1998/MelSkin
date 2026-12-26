---@meta _
-- grabbing our dependencies,
-- these funky (---@) comments are just there
--     to help VS Code find the definitions of things

---@diagnostic disable-next-line: undefined-global
local mods = rom.mods

---@module 'LuaENVY-ENVY-auto'
mods['LuaENVY-ENVY'].auto()
-- ^ this gives us `public` and `import`, among others
--    and makes all globals we define private to this plugin.
---@diagnostic disable: lowercase-global

---@diagnostic disable-next-line: undefined-global
rom = rom
---@diagnostic disable-next-line: undefined-global
_PLUGIN = _PLUGIN

-- get definitions for the game's globals
---@module 'game'
game = rom.game
---@module 'game-import'
import_as_fallback(game)

---@module 'SGG_Modding-SJSON'
sjson = mods['SGG_Modding-SJSON']
---@module 'SGG_Modding-ModUtil'
modutil = mods['SGG_Modding-ModUtil']

---@module 'SGG_Modding-Chalk'
chalk = mods["SGG_Modding-Chalk"]
---@module 'SGG_Modding-ReLoad'
reload = mods['SGG_Modding-ReLoad']

---@module 'config'
configChalk = chalk.auto 'config.lua'
-- ^ this updates our `.cfg` file in the config folder!
-- public.config = config -- so other mods can access our config

---@module 'LuaENVY-ENVY'
envy = mods['LuaENVY-ENVY']

local function DeepCopyTable( orig )
	local orig_type = type(orig)
	local copy
	if orig_type == 'table' then
		copy = {}
		-- slightly more efficient to call next directly instead of using pairs
		for k,v in next, orig, nil do
			copy[k] = DeepCopyTable(v)
		end
	else
		copy = orig
	end

	return copy
end

local function DeepConfigMetatable( orig, origCopy )
	local orig_type = type(orig)
	local proxy
	if orig_type == 'table' then
		proxy = {}
        local mt = {
            __newindex = function (t,k,v)
                orig[k] = v
                origCopy[k] = v
            end,

            __index = function (t,k)
                return origCopy[k]
            end
        }
        setmetatable(proxy, mt)
		for k,v in pairs(orig) do
			rawset(proxy, k, DeepConfigMetatable(v, origCopy[k]))
		end
	end
	return proxy
end

configCopy = DeepCopyTable(configChalk)

config = DeepConfigMetatable(configChalk, configCopy)

public.config = config

local function on_ready()
    -- what to do when we are ready, but not re-do on reload.
    if config.enabled == false then return end
    mod = modutil.mod.Mod.Register(_PLUGIN.guid)

    function mod.dump(o, depth)
        depth = depth or 0
        if type(o) == 'table' then
            local s = "\n" .. string.rep("\t", depth) .. '{\n'
            for k,v in pairs(o) do
                if type(k) ~= 'number' then k = '"'..k..'"' end
                s = s .. string.rep("\t",(depth+1)) .. '['..k..'] = ' .. mod.dump(v, depth + 1) .. ',\n'
            end
            return s .. string.rep("\t", depth) .. '}'
        elseif type(o) == "string" then
            return "\"" .. o .. "\""
        else
            return tostring(o)
        end
    end

    import 'memory_patches.lua'
    import 'presets.lua'
    import 'presets_reload.lua'
    import 'imgui.lua'
    mod.ReadPresetsFromFile()

    import 'ponydata.lua'
    import 'ponylogic.lua'

    import 'data.lua'
    import 'setupdata.lua'
    import 'obstacle.lua'
    import 'ready.lua'
    import "ponylogic_late.lua"
    -- if not mod.DressData[config.dress] then
    --     config.dress = "None"
    -- end
    import 'custom_character.lua'
    if not mod.DressData[config.dress2] then
        config.dress2 = "Azure"
    end
end

local function on_reload()
    -- what to do when we are ready, but also again on every reload.
    -- only do things that are safe to run over and over.
    if config.enabled == false then return end

    import 'reload.lua'
    import 'presets_reload.lua'
    import 'obstacle_reload.lua'

    import 'ponydata.lua'
    import 'ponylogic.lua'
    game.ScreenData.DressSelector = mod.DressScreenData.DressSelector
    if config.debug_reload == false then return end

    import 'memory_patches.lua'
    import 'ponydata.lua'
    import 'data.lua'
    import 'setupdata.lua'
end

local function on_ready_late()
    if config.enabled == false then return end
    import "ready_late.lua"
    -- create animation entries after all the external dresses have been added
    import 'sjson.lua'
end

local function on_reload_late()
    if config.enabled == false then return end
end

-- this allows us to limit certain functions to not be reloaded.
local loader = reload.auto_multiple()

-- this runs only when modutil and the game's lua is ready
modutil.once_loaded.game(function()
    loader.load("early", on_ready, on_reload)
end)

mods.on_all_mods_loaded(function()
	modutil.once_loaded.game(function()
		loader.load("late", on_ready_late, on_reload_late)
	end)
end)