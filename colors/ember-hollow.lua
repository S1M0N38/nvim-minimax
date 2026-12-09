-- Rex "Ember Hollow" (dark) for mini.hues -- prototype V5
-- verbatim Rex tokens (colors/) + transparent Normal: control for V4
-- stats: hue/bg 5.49-8.63 | hue/own-bg 4.76-7.04 | status 4.26 | todo 6.47
-- transparent Normal: the pane surface Rex draws (--super-term-bg #1b1614) shows
-- through, like a TUI whose cells use the terminal default background (pi).
-- Contrast above is measured against #1b1614.

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#171210',  -- source.background
  fg        = '#e0cfc4',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#1b1614',  -- surface
  bg_edge2  = '#272220',  -- surfaceRaised
  bg_mid    = '#39322f',  -- strokeSubtle
  bg_mid2   = '#4e4641',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#f3e8e0',  -- tt-15
  fg_edge2  = '#f3e8e0',  -- tt-15
  fg_mid    = '#94877f',  -- contentSecondary
  fg_mid2   = '#756a64',  -- contentTertiary

  -- Accent
  accent    = '#f0955c',  -- accent
  accent_bg = '#34241c',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#e06c4f',  -- ansi1
  red_bg    = '#331f1a',  -- dangerContainer
  orange    = '#e58a55',  -- red+yellow
  orange_bg = '#30241d',  -- container ladder
  yellow    = '#e8a75a',  -- ansi3
  yellow_bg = '#33261c',  -- warningContainer
  green     = '#a3b06a',  -- ansi2
  green_bg  = '#2a271d',  -- successContainer
  cyan      = '#8fb0a2',  -- ansi6
  cyan_bg   = '#1c2b25',  -- container ladder
  azure     = '#8e9fb3',  -- ansi4
  azure_bg  = '#282526',  -- infoContainer
  blue      = '#ae96a1',  -- azure+purple
  blue_bg   = '#302329',  -- container ladder
  purple    = '#c98a8e',  -- ansi5
  purple_bg = '#312323',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Let Rex paint the pane surface (it follows pane focus); only retarget the
-- inverse-text groups, which mini.hues builds with `fg = bg`.
local pane = '#1b1614'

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

vim.g.colors_name = 'ember-hollow'
