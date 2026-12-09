-- Rex "Misty Forest" (dark) for mini.hues -- prototype V5
-- verbatim Rex tokens (colors/) + transparent Normal: control for V4
-- stats: hue/bg 5.38-8.08 | hue/own-bg 4.62-6.49 | status 4.17 | todo 6.86
-- transparent Normal: the pane surface Rex draws (--super-term-bg #181e1a) shows
-- through, like a TUI whose cells use the terminal default background (pi).
-- Contrast above is measured against #181e1a.

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#131a16',  -- source.background
  fg        = '#c4d2c5',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#181e1a',  -- surface
  bg_edge2  = '#242b27',  -- surfaceRaised
  bg_mid    = '#323b35',  -- strokeSubtle
  bg_mid2   = '#454e48',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#e2ece2',  -- tt-15
  fg_edge2  = '#e2ece2',  -- tt-15
  fg_mid    = '#869288',  -- contentSecondary
  fg_mid2   = '#69746c',  -- contentTertiary

  -- Accent
  accent    = '#9dc2a0',  -- accent
  accent_bg = '#263129',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#cf7a70',  -- ansi1
  red_bg    = '#2e2823',  -- dangerContainer
  orange    = '#cd9471',  -- red+yellow
  orange_bg = '#342a23',  -- container ladder
  yellow    = '#c9ad72',  -- ansi3
  yellow_bg = '#2c2f24',  -- warningContainer
  green     = '#8fbf8f',  -- ansi2
  green_bg  = '#243127',  -- successContainer
  cyan      = '#7cb5a3',  -- ansi6
  cyan_bg   = '#222f2b',  -- container ladder
  azure     = '#77a3b5',  -- ansi4
  azure_bg  = '#212d2c',  -- infoContainer
  blue      = '#919bb8',  -- azure+purple
  blue_bg   = '#282c36',  -- container ladder
  purple    = '#a793bb',  -- ansi5
  purple_bg = '#2e2a34',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Let Rex paint the pane surface (it follows pane focus); only retarget the
-- inverse-text groups, which mini.hues builds with `fg = bg`.
local pane = '#181e1a'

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

vim.g.colors_name = 'misty-forest'
