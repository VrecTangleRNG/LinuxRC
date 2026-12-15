-- Variables
local gray = "#808080"
local red = "#FF0000"
local green = "#40FF40"
local yellow = "#FFFF40"
local blue = "#8080FF"
local magenta = "#FF40FF"
local cyan = "#40FFFF"
local white = "#FFFFFF"
local orange = "#FF8000"

-- Global
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })

-- IDE
vim.api.nvim_set_hl(0, "Comment", { fg = gray })
vim.api.nvim_set_hl(0, "Todo", { fg = red })
vim.api.nvim_set_hl(0, "String", { fg = green })
vim.api.nvim_set_hl(0, "Number", { fg = blue })
vim.api.nvim_set_hl(0, "Type", { fg = blue })
vim.api.nvim_set_hl(0, "Repeat", { fg = blue })
vim.api.nvim_set_hl(0, "Conditional", { fg = blue })
vim.api.nvim_set_hl(0, "Function", { fg = magenta })
vim.api.nvim_set_hl(0, "Identifier", { fg = cyan })
vim.api.nvim_set_hl(0, "Constant", { fg = cyan })
vim.api.nvim_set_hl(0, "Keyword", { fg = orange })
