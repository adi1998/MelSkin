local isMicrosoftStore = rom.paths.GameInstall() ~= rom.paths.Ship()

if isMicrosoftStore then
    function mod.UpdateCustomLaurelHue(hue) end
    return
end

local base_address = rom.memory.get_module_base_address()

-- sgg::GameDataManager::sAnimationData
local gamedata_animdata_ptr = base_address:add(0x550cf0)

-- robin_hood::detail::Table<1,80,sgg::HashGuid,sgg::AnimationData *,std::hash<sgg::HashGuid>,std::equal_to<sgg::HashGuid>>::findIdx<sgg::HashGuid>
local hash_animdata_table_findidx_ptr = base_address:add(0xA6C50)
local find_animdata_idx_call = rom.memory.dynamic_call("uint64_t", {"uint64_t", "uint64_t"}, hash_animdata_table_findidx_ptr)

local animationNames = {
    "CustomLaurelBurnA",
    "CustomLaurelBurnB",
    "CustomLaurelBurnC",
    "CustomLaurelBurnD",
    "CustomLaurelBurnA_Ambient",
    "CustomLaurelBurnB_Ambient",
    "CustomLaurelBurnC_Ambient",
    "CustomLaurelBurnD_Ambient",
}

local animationIds = {}

for index, anim in ipairs(animationNames) do
    table.insert(animationIds, rom.data.get_hash_guid_from_string(anim))
end

function mod.UpdateCustomLaurelHue(hue)
    for index, anim_id in ipairs(animationIds) do
        if anim_id == 0 then -- strings not yet interned or sjson hook failed
            break
        end
        local hash_ptr = rom.memory.allocate(4)
        hash_ptr:set_dword(anim_id)
        local anim_data_idx = _G[find_animdata_idx_call](gamedata_animdata_ptr:get_address(), hash_ptr:get_address())
        rom.memory.free(hash_ptr)

        local anim_data_end = gamedata_animdata_ptr:add(0x18):get_qword() -- sAnimationData.mInfo
        local anim_data_keyvals_offset = gamedata_animdata_ptr:add(0x10):deref():add(anim_data_idx * 0x10) -- &sAnimationData.mKeyVals[anim_data_idx]
        if anim_data_end == anim_data_keyvals_offset:get_address() then -- animation not found
            break
        end
        local anim_data_ptr = anim_data_keyvals_offset:add(8):deref() -- get second value of found pair
        local anim_data_def_ptr = anim_data_ptr:add(0x18) -- AnimationData.mDef
        local anim_hue_ptr = anim_data_def_ptr:add(0x190) -- AnimationDataDef.mHue
        anim_hue_ptr:set_float(hue)
    end
end