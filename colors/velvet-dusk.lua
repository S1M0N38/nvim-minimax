-- Rex "Velvet Dusk" (dark) for mini.hues -- prototype V5
-- verbatim Rex tokens (colors/) + transparent Normal: control for V4
-- stats: hue/bg 5.98-8.77 | hue/own-bg 5.12-7.08 | status 4.19 | todo 6.76
-- transparent Normal: the pane surface Rex draws (--super-term-bg #1b1525) shows
-- through, like a TUI whose cells use the terminal default background (pi).
-- Contrast above is measured against #1b1525.

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#171122',  -- source.background
  fg        = '#d6cbe6',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#1b1525',  -- surface
  bg_edge2  = '#272232',  -- surfaceRaised
  bg_mid    = '#383145',  -- strokeSubtle
  bg_mid2   = '#4c455a',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#ede6f7',  -- tt-15
  fg_edge2  = '#ede6f7',  -- tt-15
  fg_mid    = '#90869f',  -- contentSecondary
  fg_mid2   = '#726a81',  -- contentTertiary

  -- Accent
  accent    = '#c9a1f0',  -- accent
  accent_bg = '#2f253e',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#e07396',  -- ansi1
  red_bg    = '#321f33',  -- dangerContainer
  orange    = '#df9288',  -- red+yellow
  orange_bg = '#39221f',  -- container ladder
  yellow    = '#dcae76',  -- ansi3
  yellow_bg = '#312730',  -- warningContainer
  green     = '#83bb8d',  -- ansi2
  green_bg  = '#272932',  -- successContainer
  cyan      = '#7fb8c4',  -- ansi6
  cyan_bg   = '#122e33',  -- container ladder
  azure     = '#7f95dc',  -- ansi4
  azure_bg  = '#26233c',  -- infoContainer
  blue      = '#9e90de',  -- azure+purple
  blue_bg   = '#292639',  -- container ladder
  purple    = '#b98ae0',  -- ansi5
  purple_bg = '#2e2436',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Let Rex paint the pane surface (it follows pane focus); only retarget the
-- inverse-text groups, which mini.hues builds with `fg = bg`.
local pane = '#1b1525'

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

vim.g.colors_name = 'velvet-dusk'
