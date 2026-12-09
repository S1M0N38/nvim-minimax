-- Rex "Roasted Umber" (dark) for mini.hues -- prototype V5
-- verbatim Rex tokens (colors/) + transparent Normal: control for V4
-- stats: hue/bg 5.22-7.91 | hue/own-bg 4.55-6.55 | status 4.37 | todo 5.32
-- transparent Normal: the pane surface Rex draws (--super-term-bg #1a1511) shows
-- through, like a TUI whose cells use the terminal default background (pi).
-- Contrast above is measured against #1a1511.

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#16110d',  -- source.background
  fg        = '#d9c8b8',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#1a1511',  -- surface
  bg_edge2  = '#26211d',  -- surfaceRaised
  bg_mid    = '#39312b',  -- strokeSubtle
  bg_mid2   = '#4e453d',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#efe3d5',  -- tt-15
  fg_edge2  = '#efe3d5',  -- tt-15
  fg_mid    = '#93867a',  -- contentSecondary
  fg_mid2   = '#756960',  -- contentTertiary

  -- Accent
  accent    = '#c98a4b',  -- accent
  accent_bg = '#2e2217',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#cf6f52',  -- ansi1
  red_bg    = '#2f1f17',  -- dangerContainer
  orange    = '#d28a59',  -- red+yellow
  orange_bg = '#2e221b',  -- container ladder
  yellow    = '#d3a35f',  -- ansi3
  yellow_bg = '#2f2519',  -- warningContainer
  green     = '#96a86a',  -- ansi2
  green_bg  = '#28261a',  -- successContainer
  cyan      = '#8fac93',  -- ansi6
  cyan_bg   = '#1e281f',  -- container ladder
  azure     = '#8c95a8',  -- ansi4
  azure_bg  = '#272322',  -- infoContainer
  blue      = '#a2909d',  -- azure+purple
  blue_bg   = '#2c2129',  -- container ladder
  purple    = '#b58a92',  -- ansi5
  purple_bg = '#2e2123',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Let Rex paint the pane surface (it follows pane focus); only retarget the
-- inverse-text groups, which mini.hues builds with `fg = bg`.
local pane = '#1a1511'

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

vim.g.colors_name = 'roasted-umber'
