-- Rex "Glacier Mint" (light) for mini.hues -- prototype V5
-- verbatim Rex tokens (colors/) + transparent Normal: control for V4
-- stats: hue/bg 3.45-4.96 | hue/own-bg 3.07-4.36 | status 4.41 | todo 4.49
-- transparent Normal: the pane surface Rex draws (--super-term-bg #f4fbf8) shows
-- through, like a TUI whose cells use the terminal default background (pi).
-- Contrast above is measured against #f4fbf8.

if vim.o.background ~= 'light' then vim.o.background = 'light' end

local palette = {
  -- Base colors
  bg        = '#f0f9f6',  -- source.background
  fg        = '#2f4640',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#f4fbf8',  -- surface
  bg_edge2  = '#f6fbfa',  -- surfaceRaised
  bg_mid    = '#e0eae7',  -- strokeSubtle
  bg_mid2   = '#c8d4d0',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#2f4640',  -- ansi0
  fg_edge2  = '#2f4640',  -- ansi0
  fg_mid    = '#5c706a',  -- contentSecondary
  fg_mid2   = '#7b8d87',  -- contentTertiary

  -- Accent
  accent    = '#007961',  -- accent
  accent_bg = '#dfeee9',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#c05045',  -- ansi1
  red_bg    = '#eeede8',  -- dangerContainer
  orange    = '#b46b38',  -- red+yellow
  orange_bg = '#f3e9e3',  -- container ladder
  yellow    = '#a48224',  -- ansi3
  yellow_bg = '#e8eee6',  -- warningContainer
  green     = '#3d9060',  -- ansi2
  green_bg  = '#e0eee7',  -- successContainer
  cyan      = '#26948e',  -- ansi6
  cyan_bg   = '#e2efed',  -- container ladder
  azure     = '#3f7ab8',  -- ansi4
  azure_bg  = '#e2eff1',  -- infoContainer
  blue      = '#6b6ab1',  -- azure+purple
  blue_bg   = '#eaeaf5',  -- container ladder
  purple    = '#8858ab',  -- ansi5
  purple_bg = '#eee9f2',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Let Rex paint the pane surface (it follows pane focus); only retarget the
-- inverse-text groups, which mini.hues builds with `fg = bg`.
local pane = '#f4fbf8'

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

vim.g.colors_name = 'glacier-mint'
