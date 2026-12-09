-- Rex "Static Noir" (dark) for mini.hues -- prototype V5
-- verbatim Rex tokens (colors/) + transparent Normal: control for V4
-- stats: hue/bg 5.88-11.17 | hue/own-bg 5.21-9.18 | status 4.42 | todo 4.86
-- transparent Normal: the pane surface Rex draws (--super-term-bg #0e0e0e) shows
-- through, like a TUI whose cells use the terminal default background (pi).
-- Contrast above is measured against #0e0e0e.

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#0a0a0a',  -- source.background
  fg        = '#ededed',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#0e0e0e',  -- surface
  bg_edge2  = '#191919',  -- surfaceRaised
  bg_mid    = '#2c2c2c',  -- strokeSubtle
  bg_mid2   = '#404040',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#ffffff',  -- tt-15
  fg_edge2  = '#ffffff',  -- tt-15
  fg_mid    = '#818181',  -- contentSecondary
  fg_mid2   = '#656565',  -- contentTertiary

  -- Accent
  accent    = '#ff3b30',  -- accent
  accent_bg = '#2b1512',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#ff4d42',  -- ansi1
  red_bg    = '#2b1613',  -- dangerContainer
  orange    = '#f78e4f',  -- red+yellow
  orange_bg = '#291c15',  -- container ladder
  yellow    = '#e6c15c',  -- ansi3
  yellow_bg = '#262217',  -- warningContainer
  green     = '#9fd08a',  -- ansi2
  green_bg  = '#1e241c',  -- successContainer
  cyan      = '#74cfd1',  -- ansi6
  cyan_bg   = '#102323',  -- container ladder
  azure     = '#7fb2e8',  -- ansi4
  azure_bg  = '#1a2027',  -- infoContainer
  blue      = '#ada4dc',  -- azure+purple
  blue_bg   = '#1f1d2a',  -- container ladder
  purple    = '#d093d0',  -- ansi5
  purple_bg = '#261b26',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Let Rex paint the pane surface (it follows pane focus); only retarget the
-- inverse-text groups, which mini.hues builds with `fg = bg`.
local pane = '#0e0e0e'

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

vim.g.colors_name = 'static-noir'
