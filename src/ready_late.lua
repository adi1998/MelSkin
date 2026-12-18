function mod.SetAnimationWrap(base,args)
    local origname = args.Name
    local origfilename = mod.PortraitNameFileMap[origname]

    local modDressData = mod.GetModDressData()

    if modDressData.PortraitAnimSwapMap then
        args.Name = modDressData.PortraitAnimSwapMap[origname] or args.Name
        return base(args)
    end

    if origfilename then
        local newname = mod.GetPortraitNameFromCostume(origfilename, origname) or mod.GetPortraitNameFromConfig(origfilename, origname) or origname
        args.Name = newname
        return base(args)
    end

    local zagOrigFileNames = origname and ( mod.ZagMelMap[origname] or mod.ZagMelMap[origname:sub(1,-6)] )
    if zagOrigFileNames then
        local dress = mod.GetCurrentDress()
        local dressData = modDressData[dress or "None"]
        local prefix = ""
        if dressData and dressData.Portraits and dressData.Portraits[zagOrigFileNames[1]] then
            prefix = dress
        end
        local newname = prefix .. origname
        args.Name = newname
        return base(args)
    end

    if game.MapState and game.MapState.BabyPolymorph then
        local dress = mod.GetCurrentDress()
        local modDressData = mod.GetModDressData()
        local dressData = modDressData[dress]
        if dressData == nil or dressData.TyphonRivalsPortraitMap == nil then
            return base(args)
        end
        local newname = dressData.TyphonRivalsPortraitMap[origname]
        args.Name = newname or args.Name
        return base(args)
    end
    return base(args)
end

modutil.mod.Path.Context.Wrap.Static("PlayTextLines", function (source, textLines, args)
    modutil.mod.Path.Wrap("SetAnimation", mod.SetAnimationWrap)
end)

modutil.mod.Path.Context.Wrap.Static("PlayEmoteAnimFromSource", function (source, args, screen, lines)
    modutil.mod.Path.Wrap("SetAnimation", mod.SetAnimationWrap)
end)

modutil.mod.Path.Context.Wrap.Static("CloseUpgradeChoiceScreen", function (screen, button)
    modutil.mod.Path.Wrap("SetAnimation", function (base,args)
        if args.Name == "BoonSelectMelOut" then
            local dress = mod.GetCurrentDress()
            local modDressData = mod.GetModDressData()
            local dressData = modDressData[dress]
            local setAlpha = false
            if dressData ~= nil and dressData.BoonPortrait then
                args.Name = dress .. "_" .. args.Name
                setAlpha = true
            end
            local val = base(args)
            if setAlpha then
                game.SetAlpha({ Id = args.DestinationId, Fraction = 0, Duration = 0.1 })
            end
            return val
        end
        return base(args)
    end)
end)

modutil.mod.Path.Context.Env("SetPlayerDarkside", function ()
    modutil.mod.Path.Wrap("SetThingProperty", function(base,args)
        if not game.MapState.BabyPolymorph and args.Property == "GrannyTexture" then
            local dress = config.random_each_run and mod.GetCurrentRunDress() or mod.GetCurrentDressConfig()
            local modDressData = mod.GetModDressData()
            if dress and modDressData[dress] and modDressData[dress].DarkSideGrannyTexture then
                args.Value = modDressData[dress].DarkSideGrannyTexture
            end
        end
        return base(args)
    end)
end)