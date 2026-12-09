-- Rex "Cinder Peak" (dark) for mini.hues -- prototype V5
-- verbatim Rex tokens (colors/) + transparent Normal: control for V4
-- stats: hue/bg 5.56-8.55 | hue/own-bg 4.85-7.01 | status 4.36 | todo 5.51
-- transparent Normal: the pane surface Rex draws (--super-term-bg #191415) shows
-- through, like a TUI whose cells use the terminal default background (pi).
-- Contrast above is measured against #191415.

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#151011',  -- source.background
  fg        = '#ddccc6',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#191415',  -- surface
  bg_edge2  = '#252021',  -- surfaceRaised
  bg_mid    = '#383030',  -- strokeSubtle
  bg_mid2   = '#4d4443',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#f2e7e3',  -- tt-15
  fg_edge2  = '#f2e7e3',  -- tt-15
  fg_mid    = '#928582',  -- contentSecondary
  fg_mid2   = '#736866',  -- contentTertiary

  -- Accent
  accent    = '#ff6b4a',  -- accent
  accent_bg = '#351e1b',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#f25c4a',  -- ansi1
  red_bg    = '#331c1a',  -- dangerContainer
  orange    = '#f2804d',  -- red+yellow
  orange_bg = '#30211b',  -- container ladder
  yellow    = '#f0a04f',  -- ansi3
  yellow_bg = '#32241c',  -- warningContainer
  green     = '#97ad72',  -- ansi2
  green_bg  = '#27251f',  -- successContainer
  cyan      = '#8fb2a8',  -- ansi6
  cyan_bg   = '#172924',  -- container ladder
  azure     = '#9188c4',  -- ansi4
  azure_bg  = '#262129',  -- infoContainer
  blue      = '#b483ad',  -- azure+purple
  blue_bg   = '#2c202a',  -- container ladder
  purple    = '#d47a94',  -- ansi5
  purple_bg = '#302024',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Let Rex paint the pane surface (it follows pane focus); only retarget the
-- inverse-text groups, which mini.hues builds with `fg = bg`.
local pane = '#191415'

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

vim.g.colors_name = 'cinder-peak'
