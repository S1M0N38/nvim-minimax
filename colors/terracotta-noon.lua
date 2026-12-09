-- Rex "Terracotta Noon" (light) for mini.hues -- prototype V5
-- verbatim Rex tokens (colors/) + transparent Normal: control for V4
-- stats: hue/bg 3.49-4.69 | hue/own-bg 3.09-4.12 | status 4.46 | todo 4.53
-- transparent Normal: the pane surface Rex draws (--super-term-bg #fbf3ec) shows
-- through, like a TUI whose cells use the terminal default background (pi).
-- Contrast above is measured against #fbf3ec.

if vim.o.background ~= 'light' then vim.o.background = 'light' end

local palette = {
  -- Base colors
  bg        = '#f9efe6',  -- source.background
  fg        = '#4a382c',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#fbf3ec',  -- surface
  bg_edge2  = '#fbf5f0',  -- surfaceRaised
  bg_mid    = '#ebe0d6',  -- strokeSubtle
  bg_mid2   = '#d6cac0',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#4a382c',  -- ansi0
  fg_edge2  = '#4a382c',  -- ansi0
  fg_mid    = '#766559',  -- contentSecondary
  fg_mid2   = '#918276',  -- contentTertiary

  -- Accent
  accent    = '#aa4a26',  -- accent
  accent_bg = '#f4e3d8',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#bd4a2d',  -- ansi1
  red_bg    = '#f5e3d8',  -- dangerContainer
  orange    = '#b46424',  -- red+yellow
  orange_bg = '#f2e3da',  -- container ladder
  yellow    = '#a97a16',  -- ansi3
  yellow_bg = '#f1e5d7',  -- warningContainer
  green     = '#5f8a3a',  -- ansi2
  green_bg  = '#eae5d6',  -- successContainer
  cyan      = '#3e8570',  -- ansi6
  cyan_bg   = '#daebe5',  -- container ladder
  azure     = '#47709f',  -- ansi4
  azure_bg  = '#ebe5e1',  -- infoContainer
  blue      = '#796590',  -- azure+purple
  blue_bg   = '#e9e3f2',  -- container ladder
  purple    = '#9d5680',  -- ansi5
  purple_bg = '#f1e1e9',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Let Rex paint the pane surface (it follows pane focus); only retarget the
-- inverse-text groups, which mini.hues builds with `fg = bg`.
local pane = '#fbf3ec'

local function retarget(group)
  local hl = vim.api.nvim_get_hl(0, { name = group, link = false, create = false })
  if hl.fg == nil then return end
  hl.fg = pane
  vim.api.nvim_set_hl(0, group, hl)
end

vim.api.nvim_set_hl(0, 'Normal', { fg = palette.fg, bg = 'NONE' })
vim.api.nvim_set_hl(0, 'NormalNC', { link = 'Normal' })

for _, group in ipairs({
  'BufferLineTab', 'BufferLineTabSelected', 'BufferTabpages', 'CurSearch',
  'Cursor', 'Ignore', 'IncSearch', 'MCursor', 'MasonHeader',
  'MasonHeaderSecondary', 'MasonHighlightBlock',
  'MasonHighlightBlockSecondary', 'MasonMutedBlock', 'MasonMutedBlockBold',
  'MiniHipatternsFixme', 'MiniHipatternsHack', 'MiniHipatternsNote',
  'MiniHipatternsTodo', 'MiniStatuslineModeCommand',
  'MiniStatuslineModeInsert', 'MiniStatuslineModeNormal',
  'MiniStatuslineModeOther', 'MiniStatuslineModeReplace',
  'MiniStatuslineModeVisual', 'MiniTablineModifiedCurrent',
  'MiniTablineTabpagesection', 'PounceAccept', 'PounceAcceptBest',
  'PounceGap', 'PounceMatch', 'Search', 'Sneak', 'SneakLabel', 'SneakScope',
  'Substitute', 'lCursor',
}) do retarget(group) end

vim.g.colors_name = 'terracotta-noon'
