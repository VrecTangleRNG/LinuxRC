--[[ LSP configs ]]--
vim.lsp.config('*', {
  root_markers = { '.git', 'package.json', 'tsconfig.json' },
})

-- TypeScript LSP
vim.lsp.config('ts_ls', {
  cmd = { 'typescript-language-server', '--stdio' },
  filetypes = { 
    'javascript', 'javascriptreact',
    'typescript', 'typescriptreact'
  }
})
vim.lsp.enable('ts_ls')

-- C, C++, and Obj-C LSP
vim.lsp.config('clangd', {
	cmd = { 'clangd', '--background-index' },
	filetypes = { 'c', 'cpp', 'objc', 'objcpp' },
	root_markers = { 
		'compile_commands.json',
		'compile_flags.txt',
		'Makefile',
		'.git'
	}
})
vim.lsp.enable('clangd')
