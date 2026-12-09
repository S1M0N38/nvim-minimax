-- Rex "Midnight Tundra" (dark) for mini.hues -- prototype V5
-- verbatim Rex tokens (colors/) + transparent Normal: control for V4
-- stats: hue/bg 5.58-8.89 | hue/own-bg 4.81-7.18 | status 4.19 | todo 6.94
-- transparent Normal: the pane surface Rex draws (--super-term-bg #12181f) shows
-- through, like a TUI whose cells use the terminal default background (pi).
-- Contrast above is measured against #12181f.

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#0e141b',  -- source.background
  fg        = '#c9d4de',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#12181f',  -- surface
  bg_edge2  = '#1e242b',  -- surfaceRaised
  bg_mid    = '#2d353d',  -- strokeSubtle
  bg_mid2   = '#414951',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#e6eef5',  -- tt-15
  fg_edge2  = '#e6eef5',  -- tt-15
  fg_mid    = '#818b94',  -- contentSecondary
  fg_mid2   = '#656e77',  -- contentTertiary

  -- Accent
  accent    = '#8fb8d8',  -- accent
  accent_bg = '#202a35',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#d9707c',  -- ansi1
  red_bg    = '#2b2229',  -- dangerContainer
  orange    = '#da9279',  -- red+yellow
  orange_bg = '#302521',  -- container ladder
  yellow    = '#d8b174',  -- ansi3
  yellow_bg = '#292a29',  -- warningContainer
  green     = '#7fb88a',  -- ansi2
  green_bg  = '#1d2a2b',  -- successContainer
  cyan      = '#6fb5b8',  -- ansi6
  cyan_bg   = '#1d2a2b',  -- container ladder
  azure     = '#6da3cf',  -- ansi4
  azure_bg  = '#1b2834',  -- infoContainer
  blue      = '#8c98cb',  -- azure+purple
  blue_bg   = '#252731',  -- container ladder
  purple    = '#a58cc7',  -- ansi5
  purple_bg = '#29252f',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Let Rex paint the pane surface (it follows pane focus); only retarget the
-- inverse-text groups, which mini.hues builds with `fg = bg`.
local pane = '#12181f'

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

vim.g.colors_name = 'midnight-tundra'
