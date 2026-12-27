function UdpatePortraitNameFileMap(map)
    local tempMap = {}
    for k,v in pairs(map) do
        tempMap[k .. "_Exit"] = v
    end
    for k,v in pairs(tempMap) do
        map[k] = v
    end
end

public.AddEntriesToDressData = function (dressdata, packages, dressOrder)
    dressOrder = dressOrder or {}
    if mod.DressData ~= nil then
        for dress, data in pairs(dressdata) do
            if mod.DressData[dress] == nil then
                print("adding external dress", dress, data.GrannyTexture)
                mod.DressData[dress] = data
                if not game.Contains(dressOrder, dress) then
                    table.insert(dressOrder, dress)
                end
            end
        end
        for index, value in ipairs(dressOrder) do
             -- keep Custom last, as a convenient separator between skins and presets for the in-game menu.
            table.insert(mod.DressDisplayOrder, #mod.DressDisplayOrder - 1, value)
        end
        for _, package in ipairs(packages) do
            table.insert(mod.skinPackageList, package)
        end
    end
end

UdpatePortraitNameFileMap(mod.PortraitNameFileMap)
-- UdpatePortraitNameFileMap(mod.ZagMelMap)