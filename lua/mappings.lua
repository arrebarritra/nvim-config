require("nvchad.mappings")

local map = vim.keymap.set
local nomap = vim.keymap.del

-- Remove/rebind some mappings
------------------
-- NvChad
nomap("n", "<Leader>x")
------------------

-- Clear cursors with <esc>, keep LazyVim <C-l> binding
map(
	"n",
	"<Esc>",
	"<Cmd>nohlsearch<Bar>diffupdate"
		.. '<Bar>call nvim_buf_clear_namespace(0, nvim_create_namespace("nvim.multicursor"), 0, -1)'
		.. "<Bar>normal! <C-L><CR>",
	{ desc = "Redraw / Clear Search / Clear Multicursors" }
)

-- General
map("n", ";", ":", { nowait = true, desc = "Command mode" })
map("n", "<Leader>x", "<cmd>tabc<CR>", { desc = "Close tab" })
map("x", "<Leader>p", [["_dP]], { desc = "Paste without replacing clipboard" })
map("n", "C-f", ":Format<CR>", { desc = "Format file" })
map("n", "<Leader>s", ":ClangdSwitchSourceHeader<CR>", { desc = "Switch between header and source file" })

-- Telescope
map("n", "<C-p>", "<cmd>Telescope git_files<CR>", { desc = "Find files in version control" })

-- Nvim DAP
map("n", "<Leader>dl", "<cmd>lua require'dap'.step_into()<CR>", { desc = "Debugger step into" })
map("n", "<Leader>dj", "<cmd>lua require'dap'.step_over()<CR>", { desc = "Debugger step over" })
map("n", "<Leader>dk", "<cmd>lua require'dap'.step_out()<CR>", { desc = "Debugger step out" })
map("n", "<Leader>dJ", "<cmd>lua require'dap'.down()<CR>", { desc = "Debugger down" })
map("n", "<Leader>dK", "<cmd>lua require'dap'.up()<CR>", { desc = "Debugger up" })
map("n", "<Leader>d<space>", "<cmd>lua require'dap'.continue()<CR>", { desc = "Debugger continue" })
map(
	"n",
	"<Leader>db",
	"<cmd>lua require('persistent-breakpoints.api').toggle_breakpoint()<CR>",
	{ desc = "Debugger toggle breakpoint" }
)
map("n", "<Leader>dc", "<cmd>lua require'dap'.run_to_cursor()<CR>", { desc = "Debugger run to cursor" })
map(
	"n",
	"<Leader>dd",
	"<cmd>lua require('persistent-breakpoints.api').set_conditional_breakpoint()<CR>",
	{ desc = "Debugger set conditional breakpoint" }
)
map("n", "<Leader>de", "<cmd>lua require'dap'.terminate()<CR>", { desc = "Debugger reset" })
map("n", "<Leader>dr", "<cmd>lua require'dap'.run_last()<CR>", { desc = "Debugger run last" })

-- DAP UI
map("n", "<Leader>duu", "<cmd>lua require'dapui'.open()<CR>", { desc = "Debugger open UI" })
map("n", "<Leader>duc", "<cmd>lua require'dapui'.close()<CR>", { desc = "Debugger close UI" })
map("n", "<Leader>due", "<cmd>lua require'dapui'.eval()<CR>", { desc = "Debugger evaluate expression" })

-- Terminal
map({ "n", "t" }, "<C-\\>", function()
	require("nvchad.term").toggle({ pos = "float", id = "floatTerm" })
end, { desc = "Terminal Toggle Floating term" })

-- File tree
map("n", "<C-a>", "<cmd>NvimTreeToggle<Cr>", { desc = "Toggle file tree" })

-- LSP config
map(
	"n",
	"gl",
	"<cmd>lua vim.diagnostic.open_float(0, { scope = 'line', border = 'single' })<CR>",
	{ desc = "Lsp show diagnostic" }
)
map("n", "<Leader>dF", "<cmd>lua vim.diagnostic.goto_prev()<CR>", { desc = "Go to previous diagnostic" })
map("n", "<Leader>df", "<cmd>lua vim.diagnostic.goto_next()<CR>", { desc = "Go to next diagnostic" })
map("n", "<Leader>dt", "<cmd>Telescope diagnostics<CR>", { desc = "Telescope diagnostics" })
map("n", "<Leader>ca", "<cmd>lua vim.lsp.buf.code_action()<CR>", { desc = "Lsp code action" })

-- Conform
map("n", "<C-f>", function()
	require("conform").format({ async = true, lsp_fallback = true })
end, { desc = "Format current file [Conform]" })

-- Buffer delete
map("n", "<Leader>q", "<cmd>BufDel<CR>", { desc = "Close buffer" })
map("n", "<Leader>Q", "<cmd>BufDel!<CR>", { desc = "Close buffer ignore changes" })

-- Buffer line
map("n", "<TAB>", "<C-i>") -- Keep <C-i> for jump forward
map("n", "L", function()
	require("nvchad.tabufline").next()
end, { desc = "Go to next buffer" })
map("n", "H", function()
	require("nvchad.tabufline").prev()
end, { desc = "Go to previous buffer" })

-- Plenary
map("n", "<Leader>t", "<Plug>PlenaryTestFile", { desc = "Run plenary test on file" })

-- Neogen
local opts = { noremap = true, silent = true }
vim.api.nvim_set_keymap("n", "<Leader>nf", ":lua require('neogen').generate()<CR>", opts)

-- AutoSession
map("n", "<leader>gr", "<cmd>AutoSession search<CR>", { desc = "Session search" })
map("n", "<leader>gs", "<cmd>AutoSession save<CR>", { desc = "Save session" })
map("n", "<leader>ga", "<cmd>AutoSession toggle<CR>", { desc = "Toggle autosave" })

-- Overseer + CMake
map("n", "<leader>co", "<cmd>OverseerToggle<CR>", { desc = "Toggle CMake Executor" })
map("n", "<leader>cp", "<cmd>CMakeSelectConfigurePreset<CR>", { desc = "CMake Configure Preset" })
map("n", "<leader>cb", "<cmd>CMakeQuickBuild<CR>", { desc = "Build Program" })
