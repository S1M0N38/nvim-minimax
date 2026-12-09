-- Rex "Petrol Lagoon" (dark) for mini.hues -- prototype V5
-- verbatim Rex tokens (colors/) + transparent Normal: control for V4
-- stats: hue/bg 5.76-8.71 | hue/own-bg 4.91-7.03 | status 4.14 | todo 7.39
-- transparent Normal: the pane surface Rex draws (--super-term-bg #111a1c) shows
-- through, like a TUI whose cells use the terminal default background (pi).
-- Contrast above is measured against #111a1c.

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#0c1618',  -- source.background
  fg        = '#c2d8d8',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#111a1c',  -- surface
  bg_edge2  = '#1d2628',  -- surfaceRaised
  bg_mid    = '#2b3739',  -- strokeSubtle
  bg_mid2   = '#3d4b4d',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#dfeeee',  -- tt-15
  fg_edge2  = '#dfeeee',  -- tt-15
  fg_mid    = '#7c8e8f',  -- contentSecondary
  fg_mid2   = '#617172',  -- contentTertiary

  -- Accent
  accent    = '#35d0c0',  -- accent
  accent_bg = '#152f2f',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#e0736e',  -- ansi1
  red_bg    = '#2b2525',  -- dangerContainer
  orange    = '#da946b',  -- red+yellow
  orange_bg = '#32251f',  -- container ladder
  yellow    = '#d1b366',  -- ansi3
  yellow_bg = '#272c25',  -- warningContainer
  green     = '#6cc48e',  -- ansi2
  green_bg  = '#192e29',  -- successContainer
  cyan      = '#3fc4b7',  -- ansi6
  cyan_bg   = '#1c2c2a',  -- container ladder
  azure     = '#5b9fc4',  -- ansi4
  azure_bg  = '#17292f',  -- infoContainer
  blue      = '#8096c8',  -- azure+purple
  blue_bg   = '#232834',  -- container ladder
  purple    = '#9d8ccc',  -- ansi5
  purple_bg = '#292632',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Let Rex paint the pane surface (it follows pane focus); only retarget the
-- inverse-text groups, which mini.hues builds with `fg = bg`.
local pane = '#111a1c'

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

vim.g.colors_name = 'petrol-lagoon'
