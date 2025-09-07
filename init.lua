vim.g.mapleader = " "
vim.g.maplocalleader = "//"
vim.g.lazyvim_check_order = false
local opt = vim.opt

-- aparencia
opt.number = true		          -- mostra numero de linhas 
opt.relativenumber = true	    -- number de linha relativos
opt.termguicolors = true	    -- habilita cores no termial

-- indentacao
opt.tabstop = 2			          -- tamanho do tab em espacos
opt.shiftwidth = 2		        -- tamanho da indetacao automatica
opt.expandtab = true		      -- usa espacos em vez de tabs
opt.autoindent = true		      -- indentacao automatica

-- comportamento
opt.clipboard = "unnamedplus"	-- usa area de transferencia do sistema
opt.ignorecase = true		      -- ignora Mm na busca
opt.smartcase = true		      -- a menos que a busca contenha uma letra M
opt.wrap = false		          -- nao quebrar linhas longas
-- opt.mouse = "a"			      -- habilita o uso de mouse

require("config.lazy")
require("config.keymaps")

