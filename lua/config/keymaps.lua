local keymap = vim.keymap.set

-- Navegação entre janelas com Ctrl + (h, j, k, l)
keymap('n', '<C-h>', '<C-w>h') -- Move para a janela da esquerda
keymap('n', '<C-j>', '<C-w>j') -- Move para a janela de baixo
keymap('n', '<C-k>', '<C-w>k') -- Move para a janela de cima
keymap('n', '<C-l>', '<C-w>l') -- Move para a janela da direita
