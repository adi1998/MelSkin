mod.DressScreenData = {
    DressSelector = {
        Components = {},
        OpenSound = "/SFX/Menu Sounds/HadesLocationTextAppear",
        Name = "DressSelector",
        RowStartX = -(game.ScreenCenterX * 0.65),
        RowStartY = -(game.ScreenCenterY * 0.5),
        BlockPause = true,
        GamepadNavigation =
        {
            ExclusiveInteractGroup = "Combat_Menu_TraitTray",
            FreeFormSelectStepDistance = 50,
		    FreeFormSelectSuccessDistanceStep = 50,
        },
        ComponentData = {
            DefaultGroup = "Combat_Menu_TraitTray_Backing",
            UseNativeScreenCenter = true,

            Background =
            {
                Graphic = "MelSkin_Box_Preview",
                GroupName = "Combat_Menu_TraitTray",
                X = game.ScreenCenterX,
                Y = game.ScreenCenterY,
                Scale = 1,
                Text = "Select Dress",
                TextArgs =
                {
                    FontSize = 32,
                    Width = 750,
                    OffsetY = -(game.ScreenCenterY * 0.825),
                    Color = game.Color.White,
                    Font = "P22UndergroundSCHeavy",
                    ShadowBlur = 0,
                    ShadowColor = { 0, 0, 0, 0 },
                    ShadowOffset = { 0, 3 },
                },

                Children = {
                    SwitchPlayerButton =
                    {
                        Graphic = "ContextualActionButton",
                        GroupName = "Combat_Menu_TraitTray",
                        Alpha = 1,
                        OffsetY = -420,
                        OffsetX = -820,
                        Data =
                        {
                            OnMouseOverFunctionName = "MouseOverContextualAction",
                            OnMouseOffFunctionName = "MouseOffContextualAction",
                            OnPressedFunctionName = _PLUGIN.guid .. "." .. "SwitchPlayer",
                            ControlHotkeys = { "Reroll" },
                        },
                        Text = "{RR} Switch character",
                        TextArgs = game.UIData.ContextualButtonFormatLeft,
                    },
                    PageLeft =
                    {
                        Graphic = "ButtonCodexUp",
                        GroupName = "Combat_Menu_TraitTray",
                        Angle = 90,
                        Alpha = 1,
                        OffsetY = -350,
                        OffsetX = -908,
                        InteractProperties =
                        {
                            FreeFormSelectOffsetX = -30,
                            FreeFormSelectOffsetY = 330,
                        },
                        Data =
                        {
                            OnPressedFunctionName = _PLUGIN.guid .. "." .. "ScrollDressPageLeft",
                            ControlHotkeys = { "MenuUp", },
                        }
                    },
                    PageRight =
                    {
                        Graphic = "ButtonCodexDown",
                        GroupName = "Combat_Menu_TraitTray",
                        Angle = 90,
                        Alpha = 1,
                        OffsetY = -350,
                        OffsetX = 600,
                        InteractProperties =
                        {
                            FreeFormSelectOffsetX = 30,
                            FreeFormSelectOffsetY = 330,
                        },
                        Data =
                        {
                            OnPressedFunctionName = _PLUGIN.guid .. "." .. "ScrollDressPageRight",
                            ControlHotkeys = { "MenuDown", },
                        }
                    }
                }
            },

            ActionBar = {
                X = game.UIData.ContextualButtonXRight,
                Y = game.UIData.ContextualButtonY,
                BottomOffset = game.UIData.ContextualButtonBottomOffset + 40,
                RightOffset = 100,
                AutoAlignContextualButtons = true,
                AutoAlignJustification = "Right",

                ChildrenOrder =
                {
                    "CloseButton",
                    "SelectButton",
                    "RandomDressButton",
                    "FavoriteButton",
                    "ResetFavoriteButton",
                },

                Children =
                {
                    RandomDressButton =
                    {
                        Name = "ContextualActionButton",
                        Group = "Combat_Menu_TraitTray",
                        Text = "{MR} Randomize Dress Each Run",
                        TextArgs = game.UIData.ContextualButtonFormatRight,
                        Data = {
                            OnMouseOverFunctionName = "MouseOverContextualAction",
						    OnMouseOffFunctionName = "MouseOffContextualAction",
                            OnPressedFunctionName = _PLUGIN.guid .. '.' .. 'ToggleRandomDressSelection',
                            ControlHotkeys = { "MenuRight" },
                        },
                    },
                    SelectButton =
                    {
                        Graphic = "ContextualActionButton",
                        GroupName = "Combat_Menu_TraitTray",
                        Alpha = 1,
                        Data =
                        {
                            -- For display only
                            OnMouseOverFunctionName = "MouseOverContextualAction",
                            OnMouseOffFunctionName = "MouseOffContextualAction",
                        },
                        Text = "{SL} Select",
                        TextArgs = game.UIData.ContextualButtonFormatRight,
                    },

                    FavoriteButton =
                    {
                        Graphic = "ContextualActionButton",
                        GroupName = "Combat_Menu_TraitTray",
                        Alpha = 1,
                        Data =
                        {
                            -- Hotkey only
                            OnMouseOverFunctionName = "MouseOverContextualAction",
                            OnMouseOffFunctionName = "MouseOffContextualAction",
                            OnPressedFunctionName = _PLUGIN.guid .. '.' .. "ToggleFavriteDressSelection",
                            ControlHotkeys = { "ItemPin" }
                        },
                        Text = "{IP} Add/Remove Favorite",
                        TextArgs = game.UIData.ContextualButtonFormatRight,
                    },

                    ResetFavoriteButton =
                    {
                        Graphic = "ContextualActionButton",
                        GroupName = "Combat_Menu_TraitTray",
                        Alpha = 1,
                        Data =
                        {
                            OnMouseOverFunctionName = "MouseOverContextualAction",
                            OnMouseOffFunctionName = "MouseOffContextualAction",
                            OnPressedFunctionName = _PLUGIN.guid .. "." .. "ResetFavorites",
                            ControlHotkeys = { "MenuLeft" },
                        },
                        Text = "{ML} Reset Favorites",
                        TextArgs = game.UIData.ContextualButtonFormatRight,
                    },
                    CloseButton =
                    {
                        Graphic = "ContextualActionButton",
                        GroupName = "Combat_Menu_TraitTray",
                        Alpha = 1,
                        Data =
                        {
                            OnMouseOverFunctionName = "MouseOverContextualAction",
                            OnMouseOffFunctionName = "MouseOffContextualAction",
                            OnPressedFunctionName = _PLUGIN.guid .. '.' .. 'CloseDressSelector',
                            ControlHotkeys = { "Cancel", },
                        },
                        Text = "{CN} Close",
                        TextArgs = game.UIData.ContextualButtonFormatRight,
                    },
                }
            }
        }
    }
}

mod.DressCommandData = {
    IconPath = "GUI\\Screens\\BoonIcons\\Arachne_01",
    IconScale = 0.5,
    Name = "Select Dress",
    Description = "Choose from all the dresses Arachne can give plus some more",
    Type = "Command",
    Function = _PLUGIN.guid .. "." .. "OpenDressSelectorHorribleCoopHack"
}