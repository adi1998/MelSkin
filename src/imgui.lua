---@meta _
---@diagnostic disable

local previousConfig = game.DeepCopyTable(configCopy)

local r, g, b = 202/255, 105/255, 28/255
local h, s, v = rom.ImGui.ColorConvertRGBtoHSV(r, g, b)

local arm_text_hsv = { 130/360, 56/100, 89/100 }
local arm_back_hsv = { 160/360, 64/100, 38/100 }

local feet_text_hsv = {25/360, 63/100, 0/100}
local feet_back_hsv = {25/360, 65/100, 80/100}

local crown_back_hsv_list = {
    {35/360, 82/100, 95/100},
    {26/360, 88/100, 87/100},
    {0/360, 95/100, 77/100},
    {0/360, 95/100, 56/100},
    {0/360, 92/100, 39/100},
}

local zoom = false

local presetNameBuffer = ""
local prevPresetBuffer = ""

local custom_skin_build_status = ""

function round(num)
    return num >= 0 and math.floor(num + 0.5) or math.ceil(num - 0.5)
end

mod.OnRenderOnce = {}
rom.gui.add_always_draw_imgui(function ()
    if not game.IsEmpty(mod.OnRenderOnce) then
        for key, value in pairs(mod.OnRenderOnce) do
            local func, arg1, arg2, arg3 = table.unpack(value)
            func(arg1, arg2, arg3)
        end
        mod.OnRenderOnce = {}
    end
end)

rom.gui.add_imgui(function()
    if rom.ImGui.Begin("Dress Selector") then
        drawMenu()
        rom.ImGui.End()
    elseif zoom then
        zoom = false
        mod.ResetMenuZoom()
        game.killTaggedThreads(_PLUGIN.guid .. "StartHeroRotation")
    end
end)

rom.gui.add_to_menu_bar(function()
    if rom.ImGui.BeginMenu("Configure Dress") then
        drawMenu()
        rom.ImGui.EndMenu()
    elseif zoom then
        zoom = false
        mod.ResetMenuZoom()
        game.killTaggedThreads(_PLUGIN.guid .. "StartHeroRotation")
    end
end)

function writeColors()
    config.dresscolor.r = previousConfig.dresscolor.r
    config.dresscolor.g = previousConfig.dresscolor.g
    config.dresscolor.b = previousConfig.dresscolor.b

    config.haircolor.r = previousConfig.haircolor.r
    config.haircolor.g = previousConfig.haircolor.g
    config.haircolor.b = previousConfig.haircolor.b

    config.arm_hue = previousConfig.arm_hue
    config.feet_hue = previousConfig.feet_hue
    config.crown_hue = previousConfig.crown_hue
end

function readColors()
    previousConfig = game.DeepCopyTable(configCopy)
end

function drawMenu()

    if not zoom then
        AdjustZoom({ Fraction = 2.8, Duration = 0.3 })
        game.thread(mod.StartHeroRotation)
        game.thread(mod.ResetZoomAfterImGuiClose)
        zoom = true
    end

    rom.ImGui.Text("Select Dress")
    local currentDressConfig = mod.GetCurrentDressConfig()
    if rom.ImGui.BeginCombo("###dress", currentDressConfig) then
        local modDressDisplayOrder = mod.GetModDressDataOrder()
        for _, dressName in ipairs(modDressDisplayOrder) do
            if rom.ImGui.Selectable(dressName, (dressName == currentDressConfig)) then
                if dressName ~= previousConfig.dress then
                    currentDressConfig = dressName
                    mod.SetCurrentDressConfig(dressName)
                    previousConfig.dress = dressName
                    config.random_each_run = false
                    game.SetupCostume()
                    mod.ApplyCustomModel(dressName)
                    game.SetLightBarColor({ PlayerIndex = 1, Color = game.CurrentRun.Hero.LightBarColor or game.HeroData.LightBarColor })
                end
                rom.ImGui.SetItemDefaultFocus()
            end
        end
        rom.ImGui.EndCombo()
    end
    
    if currentDressConfig == "Custom" then

        local value, checked = rom.ImGui.Checkbox("Dress", config.custom_dress)
        if checked and value ~= previousConfig.custom_dress then
            config.custom_dress = value
            previousConfig.custom_dress = value
        end

        if config.custom_dress then
            rom.ImGui.SameLine()
            local value, checked = rom.ImGui.Checkbox("Color", config.custom_dress_color)
            if checked and value ~= previousConfig.custom_dress_color then
                config.custom_dress_color = value
                previousConfig.custom_dress_color = value
            end
        end

        if config.custom_dress_color and config.custom_dress then
            local value, selected = rom.ImGui.ColorEdit3("###dress_color_picker", {previousConfig.dresscolor.r/255, previousConfig.dresscolor.g/255, previousConfig.dresscolor.b/255})
            if selected then
                previousConfig.dresscolor.r = round(value[1] * 255)
                previousConfig.dresscolor.g = round(value[2] * 255)
                previousConfig.dresscolor.b = round(value[3] * 255)
            end

            rom.ImGui.SameLine()

            local value, checked = rom.ImGui.Checkbox("Bright", config.bright_dress)
            if checked and value ~= previousConfig.bright_dress then
                config.bright_dress = value
                previousConfig.bright_dress = value
            end
        end
    
        if not config.custom_dress_color and config.custom_dress then
            if rom.ImGui.BeginCombo("###cdress", config.custom_dress_base) then
                for _, dressName in ipairs(mod.CustomDressDisplayOrder) do
                    if rom.ImGui.Selectable(dressName, (dressName == config.custom_dress_base)) then
                        if dressName ~= previousConfig.custom_dress_base then
                            config.custom_dress_base = dressName
                            previousConfig.custom_dress_base = dressName
                        end
                        rom.ImGui.SetItemDefaultFocus()
                    end
                end
                rom.ImGui.EndCombo()
            end
        end

        local value, checked = rom.ImGui.Checkbox("Hair", config.custom_hair_color)
        if checked and value ~= previousConfig.custom_hair_color then
            config.custom_hair_color = value
            previousConfig.custom_hair_color = value
        end
        if config.custom_hair_color then
            local value, selected = rom.ImGui.ColorEdit3("###hair_color_picker", {previousConfig.haircolor.r/255, previousConfig.haircolor.g/255, previousConfig.haircolor.b/255})
            if selected then
                previousConfig.haircolor.r = round(value[1] * 255)
                previousConfig.haircolor.g = round(value[2] * 255)
                previousConfig.haircolor.b = round(value[3] * 255)
            end
        end
        
        local value, checked = rom.ImGui.Checkbox("Ghost Arm", config.custom_arm_color)
        if checked and value ~= previousConfig.custom_arm_color then
            config.custom_arm_color = value
            previousConfig.custom_arm_color = value
        end
        
        if config.custom_arm_color then
            local text_shifted = (arm_text_hsv[1] + previousConfig.arm_hue/360) % 1
            local r,g,b = rom.ImGui.ColorConvertHSVtoRGB(text_shifted,arm_text_hsv[2],arm_text_hsv[3])
            rom.ImGui.PushStyleColor(rom.ImGuiCol.Text, r, g, b, 1 )

            local back_shifted = (arm_back_hsv[1] + previousConfig.arm_hue/360) % 1
            r,g,b = rom.ImGui.ColorConvertHSVtoRGB(back_shifted,arm_back_hsv[2],arm_back_hsv[3])
            rom.ImGui.PushStyleColor(rom.ImGuiCol.FrameBg , r, g, b, 1)
            rom.ImGui.PushStyleColor(rom.ImGuiCol.FrameBgActive , r, g, b, 1)
            rom.ImGui.PushStyleColor(rom.ImGuiCol.FrameBgHovered , r, g, b, 1)

            value, selected = rom.ImGui.SliderInt("###armhue", previousConfig.arm_hue, 0, 360, '%d%')
            if selected then
                previousConfig.arm_hue = value
            end
            rom.ImGui.PopStyleColor(4)
            rom.ImGui.SameLine(); rom.ImGui.Text("Hue")
        end

        local value, checked = rom.ImGui.Checkbox("Feet", config.custom_feet_color)
        if checked and value ~= previousConfig.custom_feet_color then
            config.custom_feet_color = value
            previousConfig.custom_feet_color = value
        end

        if config.custom_feet_color then
            local text_shifted = (feet_text_hsv[1] + previousConfig.feet_hue/360) % 1
            local r,g,b = rom.ImGui.ColorConvertHSVtoRGB(text_shifted, feet_text_hsv[2], feet_text_hsv[3])
            rom.ImGui.PushStyleColor(rom.ImGuiCol.Text, r, g, b, 1 )

            local back_shifted = (feet_back_hsv[1] + previousConfig.feet_hue/360) % 1
            r,g,b = rom.ImGui.ColorConvertHSVtoRGB(back_shifted, feet_back_hsv[2], feet_back_hsv[3])
            rom.ImGui.PushStyleColor(rom.ImGuiCol.FrameBg , r, g, b, 1)
            rom.ImGui.PushStyleColor(rom.ImGuiCol.FrameBgActive , r, g, b, 1)
            rom.ImGui.PushStyleColor(rom.ImGuiCol.FrameBgHovered , r, g, b, 1)

            value, selected = rom.ImGui.SliderInt("###feethue", previousConfig.feet_hue, 0, 360, '%d%')
            if selected then
                previousConfig.feet_hue = value
            end
            rom.ImGui.PopStyleColor(4)
            rom.ImGui.SameLine(); rom.ImGui.Text("Hue")
        end

        local value, checked = rom.ImGui.Checkbox("Crown", config.custom_crown_color)
        if checked and value ~= previousConfig.custom_crown_color then
            config.custom_crown_color = value
            previousConfig.custom_crown_color = value
        end

        if config.custom_crown_color then
            for index, hsv in ipairs(crown_back_hsv_list) do
                local back_shifted = (hsv[1] + previousConfig.crown_hue/360) % 1
                local r,g,b = rom.ImGui.ColorConvertHSVtoRGB(back_shifted, hsv[2], hsv[3])
                rom.ImGui.PushStyleColor(rom.ImGuiCol.FrameBg , r, g, b, 1)
                rom.ImGui.PushStyleColor(rom.ImGuiCol.FrameBgActive , r, g, b, 1)
                rom.ImGui.PushStyleColor(rom.ImGuiCol.FrameBgHovered , r, g, b, 1)
                rom.ImGui.SetNextItemWidth(50)
                rom.ImGui.InputText("###crownpreview" .. index, "", 1)
                rom.ImGui.SameLine()
                rom.ImGui.PopStyleColor(3)
            end
            rom.ImGui.NewLine()

            value, selected = rom.ImGui.SliderInt("###crownhue", previousConfig.crown_hue, 0, 360, '%d%')
            if selected then
                previousConfig.crown_hue = value
            end
            rom.ImGui.SameLine(); rom.ImGui.Text("Hue")
        end

        if config.custom_arm_color or config.custom_dress or config.custom_hair_color or config.custom_feet_color or config.custom_crown_color then
            local clicked = rom.ImGui.Button("Apply")
            if clicked then
                writeColors()
                game.thread(mod.ReloadCustomTexture)
                SavePreset(true)
                game.SetLightBarColor({ PlayerIndex = 1, Color = game.CurrentRun.Hero.LightBarColor or game.HeroData.LightBarColor })
            end

            text, selected = rom.ImGui.InputText("###preset name", presetNameBuffer, 100)
            if selected and text ~= prevPresetBuffer then
                prevPresetBuffer = text
                presetNameBuffer = text
            end

            if presetNameBuffer ~= "Default" or presetNameBuffer ~= "LastApplied" then
                rom.ImGui.SameLine()
                local saveButtonText = "Save"
                if presetNameBuffer and presetNameBuffer ~= "" and mod.PresetTable[presetNameBuffer] then
                    saveButtonText = "Overwrite"
                end
                local clicked = rom.ImGui.Button(saveButtonText)
                if clicked and presetNameBuffer ~= nil and presetNameBuffer ~= "" then
                    SavePreset()
                end
            end

            if rom.ImGui.BeginCombo("###preset list", config.current_preset) then
                for presetName, preset in pairs(mod.PresetTable) do
                    if presetName ~= "LastApplied" and rom.ImGui.Selectable(presetName, (presetName == config.current_preset)) then
                        if preset.Name ~= previousConfig.current_preset then
                            config.current_preset = presetName
                            previousConfig.current_preset = presetName
                        end
                        rom.ImGui.SetItemDefaultFocus()
                    end
                end
                rom.ImGui.EndCombo()
            end

            rom.ImGui.SameLine()

            local clicked = rom.ImGui.Button("Load")
            if clicked then
                LoadPreset()
            end

            if config.current_preset ~= "Default" then
                rom.ImGui.SameLine()
                local clicked = rom.ImGui.Button("Delete")
                if clicked then
                    DeletePreset()
                end
            end

        end

    end

    rom.ImGui.Separator()

    local value, checked = rom.ImGui.Checkbox("Random Dress Each Run", config.random_each_run)
    if checked then
        config.random_each_run = value
        previousConfig.random_each_run = value
        game.SetupCostume()
        local dress = value and mod.GetCurrentRunDress() or mod.GetCurrentDressConfig()
        mod.ApplyCustomModel(dress)
        game.SetLightBarColor({ PlayerIndex = 1, Color = game.CurrentRun.Hero.LightBarColor or game.HeroData.LightBarColor })
    end

    local selected
    value, selected = rom.ImGui.SliderInt("###rpm", config.preview_rpm, 0, 200, '%d%')
    if selected and value ~= previousConfig.preview_rpm then
        config.preview_rpm = value
        previousConfig.preview_rpm = value
    end
    rom.ImGui.SameLine(); rom.ImGui.Text("RPM")
end

function mod.ResetZoomAfterImGuiClose()
    while rom.gui.is_open() do
        wait(0.3)
    end
    zoom = false
    mod.ResetMenuZoom()
    game.killTaggedThreads(_PLUGIN.guid .. "StartHeroRotation")
end

function LoadPreset(lastApplied)
    local preset = mod.PresetTable[config.current_preset]
    if lastApplied then
        preset = mod.PresetTable["LastApplied"]
    end
    config.custom_arm_color = preset.Arm ~= nil
    config.custom_feet_color = preset.Feet ~= nil
    config.custom_crown_color = preset.Crown ~= nil
    config.arm_hue = (preset.Arm or {Hue = 0}).Hue
    config.feet_hue = (preset.Feet or {Hue = 0}).Hue
    config.crown_hue = (preset.Crown or {Hue = 0}).Hue
    config.custom_hair_color = preset.Hair ~= nil
    local hairLocal = (preset.Hair or {R=0,G=0,B=0})
    config.haircolor.r = hairLocal.R
    config.haircolor.g = hairLocal.G
    config.haircolor.b = hairLocal.B
    if preset.Dress ~= nil then
        config.custom_dress = true
        if preset.Dress.Type == "Color" then
            config.custom_dress_color = true
            -- config.custom_dress_base = false
            config.dresscolor.r = preset.Dress.R
            config.dresscolor.g = preset.Dress.G
            config.dresscolor.b = preset.Dress.B
            config.bright_dress = preset.Dress.Bright
        end
        if preset.Dress.Type == "Base" then
            config.custom_dress_color = false
            config.custom_dress_base = preset.Dress.Base
        end
    else
        config.custom_dress = false
    end
    if not lastApplied then presetNameBuffer = config.current_preset end
    readColors()
end

function SavePreset(lastApplied)
    writeColors()
    local preset = {
        Name = presetNameBuffer,
    }
    if lastApplied then
        preset.Name = "LastApplied"
    end
    if config.custom_arm_color then
        preset.Arm = {
            Hue = config.arm_hue
        }
    end
    if config.custom_feet_color then
        preset.Feet = {
            Hue = config.feet_hue
        }
    end
    if config.custom_crown_color then
        preset.Crown = {
            Hue = config.crown_hue
        }
    end
    if config.custom_hair_color then
        preset.Hair = {
            R = config.haircolor.r,
            G = config.haircolor.g,
            B = config.haircolor.b,
        }
    end
    if config.custom_dress_color and config.custom_dress then
        preset.Dress = {
            Type = "Color",
            R = config.dresscolor.r,
            G = config.dresscolor.g,
            B = config.dresscolor.b,
            Bright = config.bright_dress
        }
    end
    if config.custom_dress and not config.custom_dress_color then
        preset.Dress = {
            Type = "Base",
            Base = config.custom_dress_base
        }
    end
    if not lastApplied then
        mod.PresetTable[presetNameBuffer] = preset
    else
        mod.PresetTable["LastApplied"] = preset
    end
    mod.WritePresetsToFile(lastApplied)
    if not lastApplied then
        config.current_preset = presetNameBuffer
        presetNameBuffer = ""
    end
end

function DeletePreset()
    mod.PresetTable[config.current_preset] = nil
    config.current_preset = "Default"
    mod.WritePresetsToFile()
end