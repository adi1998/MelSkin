function mod.OpenDressSelectorHorribleCoopHack(source)
    game.OpenGameStatsScreen(source, _PLUGIN.guid .. "." .. "OpenDressSelector")
end

modutil.mod.Path.Wrap("OpenGameStatsScreen", function (base, usee, modFunc)
    if modFunc then
        return game.CallFunctionName(modFunc, usee)
    end
    return base(usee)
end)

function mod.OpenDressSelector(source)
    if game.IsScreenOpen("DressSelector") then
        return
    end
    local screen = game.DeepCopyTable(game.ScreenData.DressSelector)
    screen.ComponentData.Background.ScaleX = game.ScreenScaleX
    screen.ComponentData.Background.ScaleY = game.ScreenScaleY
    screen.Amount = 0
    screen.FirstPage = 0
    screen.LastPage = 0
    screen.CurrentPage = screen.FirstPage
    screen.dress_config_suffix = ((game.CurrentRun.Hero.ObjectId == 39999) and "2") or ""
    screen.OpenedFrom = source
    local components = screen.Components
    if source then
        print(source.Name)
    end
    game.StopStatusAnimation(source)

    game.OnScreenOpened(screen)
    game.HideCombatUI(screen.Name)
    game.CreateScreenFromData(screen, screen.ComponentData)

    local index = 0
    local rowOffset = 100
    local columnOffset = 285
    local boonsPerRow = 5
    local rowsPerPage = 6
    screen.DressList = {}
    local modDressDisplayOrder = mod.GetModDressDataOrder()
    for _, dressName in ipairs(modDressDisplayOrder) do
        local rowIndex = math.floor(index / boonsPerRow)
        local pageIndex = math.floor(rowIndex / rowsPerPage)
        local offsetX = screen.RowStartX + columnOffset * (index % boonsPerRow) - 100
        local offsetY = screen.RowStartY + rowOffset * (rowIndex % rowsPerPage)
        index = index + 1
        screen.LastPage = pageIndex
        screen.DressList[pageIndex] = screen.DressList[pageIndex] or {}
        table.insert(screen.DressList[pageIndex], {
            index = index,
            pageIndex = pageIndex,
            offsetX = offsetX,
            offsetY = offsetY,
            key = dressName
        })
    end

    if mod.GetCurrentCharacter() == "Default" then
        for presetName, presetData in pairs(mod.PresetTable) do
            if presetName ~= "Default" and presetName ~= "LastApplied" then
                local rowIndex = math.floor(index / boonsPerRow)
                local pageIndex = math.floor(rowIndex / rowsPerPage)
                local offsetX = screen.RowStartX + columnOffset * (index % boonsPerRow) - 100
                local offsetY = screen.RowStartY + rowOffset * (rowIndex % rowsPerPage)
                index = index + 1
                screen.LastPage = pageIndex
                screen.DressList[pageIndex] = screen.DressList[pageIndex] or {}
                table.insert(screen.DressList[pageIndex], {
                    index = index,
                    pageIndex = pageIndex,
                    offsetX = offsetX,
                    offsetY = offsetY,
                    key = presetName,
                    preset = true,
                })
            end
        end
    end

    mod.ApplyMenuZoom(screen)
    game.thread(mod.StartHeroRotation)

    mod.DressSelectorLoadPage(screen)

    game.UseableOff({ Id = components.SwitchPlayerButton.Id, ForceHighlightOff = true })
    if game.IsAlive({ Id = (game.CurrentRun.Hero2 or {}).ObjectId }) then
        local currentPlayer = (screen.dress_config_suffix == "" and 1) or 2
        game.SetAlpha({Id = components.SwitchPlayerButton.Id, Fraction = 1})
        game.UseableOn({ Id = components.SwitchPlayerButton.Id })
        game.ModifyTextBox({Id = components.Background.Id, Text = "Select Dress - Player " .. currentPlayer})
    end

    local color = config.random_each_run and game.Color.Orange or game.Color.White
    game.ModifyTextBox({Id = screen.Components.RandomDressButton.Id, Color = color})

    game.wait(0.1)
    game.SetConfigOption({ Name = "ExclusiveInteractGroup", Value = "Combat_Menu_TraitTray" })
    screen.KeepOpen = true
    game.HandleScreenInput(screen)
end

function mod.DressSelectorLoadPage(screen, args)
    -- mod.BoonManagerPageButtons(screen, screen.Name)
    args = args or {}
    local pageDress = screen.DressList[screen.CurrentPage]
    local currentCharacter = mod.GetCurrentCharacter()
    local hero = mod["Hero" .. screen.dress_config_suffix] or {}
    hero[_PLUGIN.guid .. "RandomDressData"] = hero[_PLUGIN.guid .. "RandomDressData"] or {}
    if pageDress then
        for i, dressButtonData in ipairs(pageDress) do
            local teleportHere
            local dressKey = "DressKey" .. dressButtonData.index
            screen.Components[dressKey] = game.CreateScreenComponent({
                Name = "ButtonDefault",
                Group = "Combat_Menu_TraitTray",
                Scale = 1.1,
                ScaleX = 0.85,
                ToDestroy = true
            })
            game.SetInteractProperty({
                DestinationId = screen.Components[dressKey].Id,
                Property = "TooltipOffsetY",
                Value = 100
            })
            screen.Components[dressKey].OnPressedFunctionName = mod.SetDress
            screen.Components[dressKey].OnMouseOverFunctionName = mod.DressMouseOverButton
            screen.Components[dressKey].OnMouseOffFunctionName = mod.DressMouseOffButton
            screen.Components[dressKey].Dress = dressButtonData.key
            screen.Components[dressKey].Index = dressButtonData.index
            screen.Components[dressKey].Screen = screen
            screen.Components[dressKey].Preset = dressButtonData.preset

            if mod.CheckDressInFavorite(dressButtonData.key) then
                local icon = {
                    Name = "BlankObstacle",
                    Animation = "FilledHeartIcon",
                    Scale = 0.5,
                    Group = "Combat_Menu_TraitTray",
                    ToDestroy = true
                }
                screen.Components[dressKey.."Icon"] = game.CreateScreenComponent(icon)
                screen.Components[dressKey].Icon = screen.Components[dressKey.."Icon"]
            end

            game.Attach({
                Id = screen.Components[dressKey].Id,
                DestinationId = screen.Components.Background.Id,
                OffsetX = dressButtonData.offsetX,
                OffsetY = dressButtonData.offsetY
            })
            local text = dressButtonData.key
            local color = dressButtonData.preset and game.Color.DarkViolet or game.Color.White
            if screen.dress_config_suffix == "" then
                if mod.GetCurrentDressConfig() == text and config.random_each_run == false then
                    teleportHere = true
                    color = game.Color.Orange
                end
            else
                if config.dress2 == text and config.random_each_run == false then
                    teleportHere = true
                    color = game.Color.Orange
                end
            end

            if config.random_each_run == true and hero[_PLUGIN.guid .. "RandomDressData"][currentCharacter] == text then
                teleportHere = true
                color = game.Color.Orange
            end
            game.CreateTextBox({
                Id = screen.Components[dressKey].Id,
                Text = text,
                FontSize = 20,
                OffsetX = 0,
                OffsetY = 0,
                Width = 400,
                Color = color,
                Font = "P22UndergroundSCMedium",
                ShadowBlur = 0,
                ShadowColor = { 0, 0, 0, 1 },
                ShadowOffset = { 0, 2 },
                Justification = "Center"
            })
            if mod.CheckDressInFavorite(dressButtonData.key) then
                game.Attach({
                    Id = screen.Components[dressKey .. "Icon"].Id,
                    DestinationId = screen.Components[dressKey].Id,
                    OffsetX = -125,
                    OffsetY = -30
                })
            end

            if not game.GameState[_PLUGIN.guid .. "CostumeViewRecord"][currentCharacter][text] then
                screen.Components[dressKey .. "NewIcon"] = game.CreateScreenComponent({
                    Name = "BlankObstacle",
                    Animation = "MusicPlayerNewTrack",
                    Alpha = 1,
                    Scale = 1,
                    Group = "Combat_Menu_TraitTray",
                    ToDestroy = true
                })

                game.Attach({ Id = screen.Components[dressKey .. "NewIcon"].Id, DestinationId = screen.Components[dressKey].Id, OffsetX = 125, OffsetY = -30 })
            end

            if teleportHere and not args.SkipCursorTeleport then
                game.TeleportCursor({ DestinationId = screen.Components[dressKey].Id, ForceUseCheck = true})
            end
            if args.TeleportToFirst and i == 1 then
                game.TeleportCursor({ DestinationId = screen.Components[dressKey].Id, ForceUseCheck = true})
            end
        end
    end
    if screen.CurrentPage == screen.LastPage then
        game.SetAlpha({Fraction = 0, Id = screen.Components.PageRight.Id})
        game.UseableOff({Id = screen.Components.PageRight.Id, ForceHighlightOff = true})
    else
        game.SetAlpha({Fraction = 1, Id = screen.Components.PageRight.Id})
        game.UseableOn({Id = screen.Components.PageRight.Id})
    end

    if screen.CurrentPage == screen.FirstPage then
        game.SetAlpha({Fraction = 0, Id = screen.Components.PageLeft.Id})
        game.UseableOff({Id = screen.Components.PageLeft.Id, ForceHighlightOff = true})
    else
        game.SetAlpha({Fraction = 1, Id = screen.Components.PageLeft.Id})
        game.UseableOn({Id = screen.Components.PageLeft.Id})
    end
end

function mod.DressMouseOverButton(button)
    local screen = button.Screen
    if screen.Closing then
        return
    end
    game.GenericMouseOverPresentation( button )
    screen.SelectedItem = button

	-- update just for preview
    local dress = button.Dress
    if button.Preset then
        dress = "Custom"
    end
    local dressGrannyTexture = mod.GetDressGrannyTexture(dress)
    if screen.dress_config_suffix == "" then
        game.SetThingProperty({Property = "GrannyTexture", Value = dressGrannyTexture, DestinationId = mod.Player1Id})
    else
        game.SetThingProperty({Property = "GrannyTexture", Value = dressGrannyTexture, DestinationId = mod.Player2Id})
    end
    mod.ApplyCustomModel(dress)

    game.GameState[_PLUGIN.guid .. "CostumeViewRecord"][mod.GetCurrentCharacter()][button.Dress] = true

    local dressKey = "DressKey" .. button.Index

    if screen.Components[dressKey .. "NewIcon"] then
        game.SetAlpha({Fraction = 0, Duration = 0.2, Id = screen.Components[dressKey .. "NewIcon"].Id})
    end
end

function mod.DressMouseOffButton(button)
    local screen = button.Screen
    screen.SelectedItem = nil

    local dress = config.random_each_run and mod.GetCurrentRunDress() or mod.GetCurrentDressConfig()
    mod.ApplyCustomModel(dress)

    game.SetupCostume()
end

function mod.SetDress(screen,button)
    local dress = button.Dress
    if button.Preset then
        dress = "Custom"
        config.current_preset = button.Dress
        LoadPreset()
        writeColors()
        game.thread(mod.ReloadCustomTexture)
        SavePreset(true)
    end
    if screen.dress_config_suffix == "" then
        mod.SetCurrentDressConfig(dress)
    elseif screen.dress_config_suffix == "1" then
        config["dress" .. screen.dress_config_suffix] = button.Dress
    end
    config.random_each_run = false
    game.SetupCostume()
    mod.ApplyCustomModel(button.Dress)
    game.SetLightBarColor({ PlayerIndex = 1, Color = game.CurrentRun.Hero.LightBarColor or game.HeroData.LightBarColor })
    mod.DressSelectorReloadPage(screen)
end

function mod.DressSelectorReloadPage(screen, args)
    local ids = {}
    local color = config.random_each_run and game.Color.Orange or game.Color.White
    game.ModifyTextBox({Id = screen.Components.RandomDressButton.Id, Color = color})
    for i, component in pairs(screen.Components) do
        if component.ToDestroy and i ~= "PageRight" and i~="PageLeft" then
            table.insert(ids, component.Id)
        end
    end
    game.Destroy({ Ids = ids })
    if game.IsAlive({ Id = (game.CurrentRun.Hero2 or {}).ObjectId }) then
        local currentPlayer = (screen.dress_config_suffix == "" and 1) or 2
        game.ModifyTextBox({Id = screen.Components.Background.Id, Text = "Select Dress - Player " .. currentPlayer})
    end
    mod.DressSelectorLoadPage(screen, args)
end

function mod.ToggleRandomDressSelection(screen, button)
    config.random_each_run = config.random_each_run == false
    local color = game.Color.White
    if config.random_each_run then
        color = game.Color.Orange
    end
	game.SetupCostume()

    local dress = config.random_each_run and mod.GetCurrentRunDress() or mod.GetCurrentDressConfig()
    mod.ApplyCustomModel(dress)

    game.SetLightBarColor({ PlayerIndex = 1, Color = game.CurrentRun.Hero.LightBarColor or game.HeroData.LightBarColor })
    game.ModifyTextBox({Id = button.Id, Color = color})
    mod.DressSelectorReloadPage(screen)
end

function mod.CloseDressSelector(screen)
    if screen.SelectedItem then
        mod.DressMouseOffButton(screen.SelectedItem)
    end
    game.Destroy({Ids = {screen.ZoomLockId}})
    game.ShowCombatUI(screen.Name)
    game.SetConfigOption({ Name = "ExclusiveInteractGroup", Value = nil })
    game.OnScreenCloseStarted(screen)
    game.CloseScreen(game.GetAllIds(screen.Components), 0.15)
    game.OnScreenCloseFinished(screen)
    game.notifyExistingWaiters("DressSelector")
    mod.ResetMenuZoom()
	game.SetupCostume()
    game.killTaggedThreads(_PLUGIN.guid .. "StartHeroRotation")
    if screen.OpenedFrom then
        mod.CheckRestartStatusAnimation(screen.OpenedFrom)
    end
end

function mod.ToggleFavriteDressSelection(screen, button)
    if not screen.SelectedItem or screen.SelectedItem.Preset then
        return
    end
    local dressName = screen.SelectedItem.Dress
    print("favorite toggle",dressName)
    if mod.CheckDressInFavorite(dressName) then
        mod.RemoveFavoriteDress(dressName)
    else
        mod.AddFavoriteDress(dressName)
    end
    mod.DressSelectorReloadPage(screen, {SkipCursorTeleport = true})
end

function mod.ResetFavorites(screen, button)
    local currentCharacter = mod.GetCurrentCharacter()
    if currentCharacter == "Default" then
        game.GameState.ModFavoriteDressList = {}
    else
        game.GameState.CustomCharacterFavoriteDressList[currentCharacter] = {}
    end
    mod.DressSelectorReloadPage(screen)
end

function mod.FavoriteAll(screen, button)
    game.GameState.ModFavoriteDressList = game.DeepCopyTable(mod.DressDisplayOrder)
    mod.DressSelectorReloadPage(screen)
end

function mod.ApplyMenuZoom(screen, id)

    if game.CurrentRun.CurrentRoom ~= nil then
        if game.CurrentRun.CurrentRoom.CameraZoomWeights ~= nil then
            for id, _ in pairs( game.CurrentRun.CurrentRoom.CameraZoomWeights ) do
                game.SetCameraZoomWeight({ Id = id, Weight = 1, ZoomSpeed = 1.0 })
            end
        end
    end

    if game.CurrentHubRoom ~= nil then
        if game.CurrentHubRoom.CameraZoomWeights ~= nil then
            for id, _ in pairs( game.CurrentHubRoom.CameraZoomWeights ) do
                game.SetCameraZoomWeight({ Id = id, Weight = 1, ZoomSpeed = 1.0 })
            end
        end
    end

    game.ClearCameraClamp({ LerpTime = 0 })
    local offsetY = -70
    if game.HeroHasTrait("TorchAutofireAspect") then
        offsetY = -110
    end

    id = id or game.CurrentRun.Hero.ObjectId

    local lockId = id

    if id ~= 39999 then
        local location = game.GetLocation({Id = id})
        lockId = game.SpawnObstacle({ Name = "InvisibleTarget", LocationX = location.X, LocationY = location.Y })
        screen.ZoomLockId = lockId
    end

    local screenScaleOffestXMultiplier = ( 0.5 + game.ScreenScaleX / 2 )

    local characterMenuData = mod.GetCharacterMenuZoomData()
    local charOffsetY = characterMenuData.OffsetY or 0
    local charZoom = characterMenuData.ZoomFraction or 1

    if game.CurrentHubRoom and game.CurrentHubRoom.Name == "Hub_Main" then
        game.thread(game.LockCamera,{Id = lockId, OffsetX = - 530 * screenScaleOffestXMultiplier / charZoom, OffsetY = offsetY + charOffsetY, Duration = 0.35})
        game.AdjustZoom({ Fraction = 1.4 * charZoom, Duration = 0.35 })
        game.SetScale({ Id = game.CurrentRun.Hero.ObjectId, Fraction = 1.7 })
    else
        game.thread(game.LockCamera,{Id = lockId, OffsetX = - 265 * screenScaleOffestXMultiplier / charZoom, OffsetY = offsetY + charOffsetY, Duration = 0.35})
        game.AdjustZoom({ Fraction = 2.8 * charZoom, Duration = 0.35 })
    end
end

function mod.ResetMenuZoom()
    local defaultZoom = 1.0
    if game.CurrentHubRoom ~= nil then
        defaultZoom = game.CurrentHubRoom.ZoomFraction or defaultZoom
    else
        defaultZoom = game.CurrentRun.CurrentRoom.ZoomFraction or defaultZoom
    end

    if game.CurrentRun.CurrentRoom ~= nil then
        if game.CurrentRun.CurrentRoom.CameraZoomWeights ~= nil then
            for id, weight in pairs( game.CurrentRun.CurrentRoom.CameraZoomWeights ) do
                game.SetCameraZoomWeight({ Id = id, Weight = weight, ZoomSpeed = 1.0 })
            end
        end
    end

    if game.CurrentHubRoom ~= nil then
        if game.CurrentHubRoom.CameraZoomWeights ~= nil then
            for id, weight in pairs( game.CurrentHubRoom.CameraZoomWeights ) do
                game.SetCameraZoomWeight({ Id = id, Weight = weight, ZoomSpeed = 1.0 })
            end
        end
    end

    game.thread(game.LockCamera,{Id = game.CurrentRun.Hero.ObjectId, Duration = 0.3})
    game.AdjustZoom({ Fraction = defaultZoom, Duration = 0.3 })
    if game.CurrentHubRoom and game.CurrentHubRoom.Name == "Hub_Main" then
        game.SetScale({ Id = game.CurrentRun.Hero.ObjectId, Fraction = 1 })
    end
end

-- courtsey of @magic_gonads
local world_to_screen
local screen_to_world

local a,b = 1, 0 -- or 0.5, 0 if it's the wrong way around
local c,d = 0, 0.5 -- or 0, 1 if it's the wrong way around

function world_to_screen(world_angle)
    local t = world_angle

    -- world coords
    -- assuming z = 0
    -- don't need radius as it will cancel in atan2
    local x = math.cos(t)
    local y = math.sin(t)

    -- world coords -> screen coords
    local x2 = a*x + b*y
    local y2 = c*x + d*y

    -- screen angle
    return math.atan2(y2,x2) -- y first in lua's atan2
end

function screen_to_world(screen_angle)
    local t = screen_angle

    -- screen coords
    -- don't need radius as it will cancel in atan2
    local x = math.cos(t)
    local y = math.sin(t)

    -- world coords -> screen coords
    -- assuming z = 0
    -- don't need to divide by determinant as it will cancel in atan2
    local x2 = d*x - b*y
    local y2 = a*y - c*x

    -- world angle
    return math.atan2(y2,x2) -- y first in lua's atan2
end

function mod.StartHeroRotation(id)
    local angle = 270
    local updateRate = 120
    local denom = 60*updateRate/360
    id = id or game.CurrentRun.Hero.ObjectId
    while true do
        local step = config.preview_rpm/denom
        local angle_used = math.deg(world_to_screen(math.rad(angle)))
        game.SetGoalAngle({Id = id, Angle = angle_used})
        game.waitUnmodified(1/updateRate, _PLUGIN.guid .. "StartHeroRotation")
        angle = (angle + step)%360
    end
end

function mod.SwitchPlayer(screen, button)
    local currentPlayer = (screen.dress_config_suffix == "" and 1) or 2
    local newPlayer = (currentPlayer == 1 and 2) or 1
    -- mod.ResetMenuZoom()
    game.killTaggedThreads(_PLUGIN.guid .. "StartHeroRotation")
    game.wait(0.1)
    screen.dress_config_suffix = ((newPlayer == 2) and "2") or ""
    game.thread(mod.StartHeroRotation, (newPlayer == 2 and 39999) or mod.Player1Id)
    game.Destroy({Ids = {screen.ZoomLockId}})
    mod.ApplyMenuZoom(screen, (newPlayer == 2 and 39999) or mod.Player1Id)
    mod.DressSelectorReloadPage(screen)
end

function mod.ScrollDressPageLeft(screen, button)
    if screen.CurrentPage > screen.FirstPage then
        screen.CurrentPage = screen.CurrentPage - 1
        game.GenericScrollPresentation( screen, button )
        mod.DressSelectorReloadPage(screen, {TeleportToFirst = true})
    end
end

function mod.ScrollDressPageRight(screen, button)
    if screen.CurrentPage < screen.LastPage then
        screen.CurrentPage = screen.CurrentPage + 1
        game.GenericScrollPresentation( screen, button )
        mod.DressSelectorReloadPage(screen, {TeleportToFirst = true})
    end
end