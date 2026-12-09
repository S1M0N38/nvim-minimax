-- Rex "Merino Light" (light) for mini.hues -- prototype V5
-- verbatim Rex tokens (colors/) + transparent Normal: control for V4
-- stats: hue/bg 4.93-7.39 | hue/own-bg 4.25-6.19 | status 4.50 | todo 4.60
-- transparent Normal: the pane surface Rex draws (--super-term-bg #ffffff) shows
-- through, like a TUI whose cells use the terminal default background (pi).
-- Contrast above is measured against #ffffff.

if vim.o.background ~= 'light' then vim.o.background = 'light' end

local palette = {
  -- Base colors
  bg        = '#ffffff',  -- source.background
  fg        = '#1f2328',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#fafbfc',  -- surfaceRaised
  bg_edge2  = '#f8f9fb',  -- surface
  bg_mid    = '#e7e9eb',  -- strokeSubtle
  bg_mid2   = '#d1d2d5',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#1f2328',  -- content
  fg_edge2  = '#1f2328',  -- content
  fg_mid    = '#696d71',  -- contentSecondary
  fg_mid2   = '#878a8e',  -- contentTertiary

  -- Accent
  accent    = '#0667d8',  -- accent
  accent_bg = '#e6effc',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#cf222e',  -- ansi1
  red_bg    = '#fee9e7',  -- dangerContainer
  orange    = '#b7481e',  -- red+yellow
  orange_bg = '#f9eae5',  -- container ladder
  yellow    = '#9d5c00',  -- ansi3
  yellow_bg = '#f5ede5',  -- warningContainer
  green     = '#116329',  -- ansi2
  green_bg  = '#e5ede6',  -- successContainer
  cyan      = '#1b7c83',  -- ansi6
  cyan_bg   = '#e1f1f3',  -- container ladder
  azure     = '#0969da',  -- ansi4
  azure_bg  = '#e6effc',  -- infoContainer
  blue      = '#5b5fdd',  -- azure+purple
  blue_bg   = '#eaedfa',  -- container ladder
  purple    = '#8250df',  -- ansi5
  purple_bg = '#eeebf9',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Let Rex paint the pane surface (it follows pane focus); only retarget the
-- inverse-text groups, which mini.hues builds with `fg = bg`.
local pane = '#ffffff'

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

vim.g.colors_name = 'merino-light'
