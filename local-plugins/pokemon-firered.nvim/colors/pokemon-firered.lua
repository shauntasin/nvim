vim.cmd("highlight clear")
vim.g.colors_name = "pokemon-firered"
vim.o.termguicolors = true

local hi = function(group, opts)
	vim.api.nvim_set_hl(0, group, opts)
end

local is_light = vim.o.background == "light"

local dark = {
	fg = "#f0c8a0",
	fg_dim = "#d8a880",
	fg_muted = "#8a7060",
	flame = "#e85820",
	flame_bright = "#f07838",
	ember = "#c83820",
	ember_dim = "#a02818",
	amber = "#e8a030",
	amber_bright = "#f0c060",
	water = "#3870b0",
	water_bright = "#5898d8",
	grass = "#58a028",
	grass_bright = "#78c048",
	violet = "#a04898",
	violet_bright = "#c068b0",
	charcoal = "#1a1210",
	charcoal_mid = "#382820",
	charcoal_light = "#5a3828",
	parchment = "#fff0e0",
	parchment_dim = "#d8c0a0",
}

local light = {
	fg = "#4a2010",
	fg_dim = "#5a3828",
	fg_muted = "#a08870",
	flame = "#c83820",
	flame_bright = "#e85820",
	ember = "#a02818",
	ember_dim = "#801808",
	amber = "#b88020",
	amber_bright = "#e8a030",
	water = "#305898",
	water_bright = "#3870b0",
	grass = "#488820",
	grass_bright = "#58a028",
	violet = "#883880",
	violet_bright = "#a04898",
	charcoal = "#2a1008",
	charcoal_mid = "#5a3828",
	charcoal_light = "#8a7060",
	parchment = "#fff0e0",
	parchment_dim = "#f0dcc0",
	parchment_dark = "#e0c8a0",
}

local c = is_light and light or dark

-- UI
hi("Normal", { fg = c.fg, bg = c.none })
hi("NormalFloat", { fg = c.fg, bg = is_light and c.parchment or c.charcoal_mid })
hi("NormalNC", { fg = c.fg_dim, bg = c.none })
hi("FloatBorder", { fg = c.flame, bg = is_light and c.parchment or c.charcoal_mid })
hi("FloatTitle", { fg = c.amber, bg = is_light and c.parchment or c.charcoal_mid, bold = true })
hi("Cursor", { fg = c.parchment, bg = c.flame })
hi("CursorLine", { bg = is_light and "#f0dcc0" or "#2a1c14" })
hi("CursorColumn", { bg = is_light and "#f0dcc0" or "#2a1c14" })
hi("ColorColumn", { bg = is_light and "#e8d8c0" or "#281810" })
hi("LineNr", { fg = c.fg_muted })
hi("CursorLineNr", { fg = c.flame, bold = true })
hi("SignColumn", { fg = c.fg_muted, bg = c.none })
hi("VertSplit", { fg = is_light and c.parchment_dark or c.charcoal_light })
hi("WinSeparator", { fg = is_light and c.parchment_dark or c.charcoal_light })
hi("StatusLine", { fg = c.fg, bg = is_light and c.parchment_dim or c.charcoal_mid })
hi("StatusLineNC", { fg = c.fg_muted, bg = is_light and c.parchment or c.charcoal_mid })
hi("TabLine", { fg = c.fg_muted, bg = is_light and c.parchment or c.charcoal_mid })
hi("TabLineSel", { fg = c.parchment, bg = c.flame, bold = true })
hi("TabLineFill", { bg = is_light and c.parchment or c.charcoal_mid })
hi("Pmenu", { fg = c.fg, bg = is_light and c.parchment or c.charcoal_mid })
hi("PmenuSel", { fg = c.parchment, bg = c.flame })
hi("PmenuSbar", { bg = is_light and c.parchment_dim or c.charcoal_light })
hi("PmenuThumb", { bg = c.flame })
hi("Visual", { bg = is_light and "#e8c8a0" or "#4a2818" })
hi("Search", { fg = c.charcoal, bg = c.amber_bright })
hi("IncSearch", { fg = c.parchment, bg = c.flame })
hi("MatchParen", { fg = c.amber_bright, bold = true, underline = true })
hi("Folded", { fg = c.fg_muted, bg = is_light and c.parchment or c.charcoal_mid })
hi("FoldColumn", { fg = c.fg_muted, bg = c.none })
hi("NonText", { fg = is_light and c.parchment_dark or c.charcoal_light })
hi("SpecialKey", { fg = is_light and c.parchment_dark or c.charcoal_light })
hi("Directory", { fg = c.water })
hi("Title", { fg = c.flame, bold = true })
hi("ErrorMsg", { fg = c.ember, bold = true })
hi("WarningMsg", { fg = c.amber, bold = true })
hi("MoreMsg", { fg = c.grass })
hi("Question", { fg = c.grass })
hi("WildMenu", { fg = c.parchment, bg = c.flame })
hi("DiffAdd", { bg = is_light and "#d0e8b0" or "#1a3010" })
hi("DiffChange", { bg = is_light and "#e0d0c0" or "#282018" })
hi("DiffDelete", { fg = c.ember, bg = is_light and "#f0d0c0" or "#301010" })
hi("DiffText", { bg = is_light and "#d0b898" or "#3a2818", bold = true })
hi("SpellBad", { undercurl = true, sp = c.ember })
hi("SpellCap", { undercurl = true, sp = c.water })

-- Syntax
hi("Comment", { fg = c.fg_muted, italic = true })
hi("Constant", { fg = c.violet })
hi("String", { fg = c.grass })
hi("Character", { fg = c.grass })
hi("Number", { fg = c.violet })
hi("Boolean", { fg = c.violet, bold = true })
hi("Float", { fg = c.violet })
hi("Identifier", { fg = c.fg })
hi("Function", { fg = c.flame, bold = true })
hi("Statement", { fg = c.ember })
hi("Conditional", { fg = c.ember, bold = true })
hi("Repeat", { fg = c.ember })
hi("Label", { fg = c.ember })
hi("Operator", { fg = c.fg_dim })
hi("Keyword", { fg = c.ember, bold = true })
hi("Exception", { fg = c.ember_dim })
hi("PreProc", { fg = c.amber })
hi("Include", { fg = c.water })
hi("Define", { fg = c.water })
hi("Macro", { fg = c.amber })
hi("PreCondit", { fg = c.amber })
hi("Type", { fg = c.water })
hi("StorageClass", { fg = c.ember })
hi("Structure", { fg = c.water })
hi("Typedef", { fg = c.water })
hi("Special", { fg = c.amber })
hi("SpecialChar", { fg = c.amber })
hi("Tag", { fg = c.flame })
hi("Delimiter", { fg = c.fg_dim })
hi("SpecialComment", { fg = c.fg_muted, bold = true })
hi("Debug", { fg = c.ember })
hi("Underlined", { underline = true })
hi("Error", { fg = c.ember, bold = true })
hi("Todo", { fg = c.amber, bold = true })

-- Treesitter
hi("@variable", { fg = c.fg })
hi("@function", { fg = c.flame, bold = true })
hi("@function.builtin", { fg = c.flame })
hi("@keyword", { fg = c.ember, bold = true })
hi("@string", { fg = c.grass })
hi("@type", { fg = c.water })
hi("@type.builtin", { fg = c.water, italic = true })
hi("@comment", { fg = c.fg_muted, italic = true })
hi("@punctuation", { fg = c.fg_dim })
hi("@constant", { fg = c.violet })
hi("@constant.builtin", { fg = c.violet, bold = true })
hi("@property", { fg = c.fg })
hi("@parameter", { fg = c.fg, italic = true })
hi("@tag", { fg = c.flame })
hi("@tag.attribute", { fg = c.amber })
hi("@tag.delimiter", { fg = c.fg_dim })

-- Diagnostics
hi("DiagnosticError", { fg = c.ember })
hi("DiagnosticWarn", { fg = c.amber })
hi("DiagnosticInfo", { fg = c.water })
hi("DiagnosticHint", { fg = c.grass })
hi("DiagnosticUnderlineError", { undercurl = true, sp = c.ember })
hi("DiagnosticUnderlineWarn", { undercurl = true, sp = c.amber })
hi("DiagnosticUnderlineInfo", { undercurl = true, sp = c.water })
hi("DiagnosticUnderlineHint", { undercurl = true, sp = c.grass })

-- Git
hi("GitSignsAdd", { fg = c.grass })
hi("GitSignsChange", { fg = c.water })
hi("GitSignsDelete", { fg = c.ember })

-- Telescope
hi("TelescopeBorder", { fg = c.flame })
hi("TelescopePromptBorder", { fg = c.amber })
hi("TelescopeResultsBorder", { fg = c.flame })
hi("TelescopePreviewBorder", { fg = c.flame })
hi("TelescopeTitle", { fg = c.amber, bold = true })
hi("TelescopePromptTitle", { fg = c.parchment, bg = c.flame, bold = true })
hi("TelescopeResultsTitle", { fg = c.parchment, bg = c.ember, bold = true })
hi("TelescopePreviewTitle", { fg = c.parchment, bg = c.water, bold = true })
hi("TelescopeSelection", { bg = is_light and "#e8c8a0" or "#3a2018" })

-- Indent
hi("IndentBlanklineChar", { fg = is_light and c.parchment_dark or c.charcoal_light })
hi("IblIndent", { fg = is_light and c.parchment_dark or c.charcoal_light })
hi("IblScope", { fg = c.flame })

-- Lazy / Mason / Which-key
hi("LazyButton", { fg = c.fg, bg = is_light and c.parchment_dim or c.charcoal_mid })
hi("LazyButtonActive", { fg = c.parchment, bg = c.flame, bold = true })
hi("WhichKey", { fg = c.flame })
hi("WhichKeyGroup", { fg = c.amber })
hi("WhichKeyDesc", { fg = c.fg })
hi("WhichKeySeparator", { fg = c.fg_muted })
