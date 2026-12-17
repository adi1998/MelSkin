local config = {
  enabled = true;
  dress = "None";
  dress2 = "Azure";
  random_each_run = false;
  debug_reload = false;
  dresscolor = { r = 202, g = 105, b = 28 },
  haircolor = { r = 203, g = 178, b = 121 },
  arm_hue = 0,
  feet_hue = 0,
  crown_hue = 0,
  custom_dress_color = false,
  custom_hair_color = false,
  custom_dress = false,
  custom_dress_base = "None",
  custom_arm_color = false,
  custom_feet_color = false,
  custom_crown_color = false,
  use_exe = true,
  bright_dress = false,
  current_preset = "Default",
  preview_rpm = 10,
}

local configDesc = {
  dress = "Select a skin from Lavender, Azure, Emerald, Onyx, Fuchsia, Gilded, Moonlight, Crimson, and more";
  dress2 = "Select a skin for player 2 when Coop mod is installed";
  random_each_run = "Choose a dress randomly at the start of the run.";
  debug_reload = "Meant for dev/debug purposes";
  arm_hue = "Hue shift for Mel Arm Glow (0-360)";
  custom_dress_color = "Use a custom color for the dress";
  custom_hair_color = "Use a custom color for the dress";
  custom_dress = "Enable custom dress customization";
  custom_dress_base = "Use base game dress for Custom skin";
  custom_arm_color = "Set a custom arm glow hue";
  use_exe = "DEBUG: set false to use the script instead of exe";
  bright_dress = "Use a bright dress as the custom dress base";
  current_preset = "Current preset selected in the preset selector ImGui";
  preview_rpm = "Melinoe's rotation rate during the dress selection screen";
}

return config, configDesc