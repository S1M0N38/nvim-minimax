-- Rex "Merino Dark" (dark) for mini.hues -- prototype V5
-- verbatim Rex tokens (colors/) + transparent Normal: control for V4
-- stats: hue/bg 7.45-9.07 | hue/own-bg 6.08-7.38 | status 4.47 | todo 4.54
-- transparent Normal: the pane surface Rex draws (--super-term-bg #0d1117) shows
-- through, like a TUI whose cells use the terminal default background (pi).
-- Contrast above is measured against #0d1117.

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#0d1117',  -- source.background
  fg        = '#e6edf3',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#0f1319',  -- surface
  bg_edge2  = '#1e2023',  -- surfaceRaised
  bg_mid    = '#2e3135',  -- strokeSubtle
  bg_mid2   = '#424549',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#ffffff',  -- tt-15
  fg_edge2  = '#ffffff',  -- tt-15
  fg_mid    = '#82878c',  -- contentSecondary
  fg_mid2   = '#666a6f',  -- contentTertiary

  -- Accent
  accent    = '#3485fa',  -- accent
  accent_bg = '#142134',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#ff7b72',  -- ansi1
  red_bg    = '#2e2125',  -- dangerContainer
  orange    = '#e98c53',  -- red+yellow
  orange_bg = '#2e2018',  -- container ladder
  yellow    = '#d29922',  -- ansi3
  yellow_bg = '#27241f',  -- warningContainer
  green     = '#3fb950',  -- ansi2
  green_bg  = '#162822',  -- successContainer
  cyan      = '#39c5cf',  -- ansi6
  cyan_bg   = '#132829',  -- container ladder
  azure     = '#58a6ff',  -- ansi4
  azure_bg  = '#182536',  -- infoContainer
  blue      = '#939aff',  -- azure+purple
  blue_bg   = '#212231',  -- container ladder
  purple    = '#bc8cff',  -- ansi5
  purple_bg = '#26212f',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Let Rex paint the pane surface (it follows pane focus); only retarget the
-- inverse-text groups, which mini.hues builds with `fg = bg`.
local pane = '#0d1117'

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

vim.g.colors_name = 'merino-dark'
