------------------------------------------------------------
-- Opciones generales
------------------------------------------------------------
if vim.fn.has("win32") == 1 then  -- windows -> powershell ; linux -> bash
	vim.opt.shell = "powershell"
else
	vim.opt.shell = "/bin/bash"
end

-- vim.o.winborder = "rounded"
vim.o.winborder = "solid"
vim.opt.undofile = true
vim.opt.undodir = vim.fn.expand("/tmp/.undodir")
vim.cmd("syntax on")
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true  -- Reemplazar tab con espacios
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.termguicolors = true
-- vim.opt.wrap = false  -- no hacer salto de linea al llegar al final de la pantalla
vim.opt.list = true
vim.opt.listchars = {
  trail = " ",  -- Espacios al final de línea
  tab = "> ",  -- tabs
}

------------------------------------------------------------
-- Funciones
------------------------------------------------------------
-- Ejecutar archivo actual según su extensión
function _G.RunFile()
  vim.cmd("w")
  local file = vim.fn.expand("%:p")
  local ext = vim.fn.expand("%:e")
  local cmd = nil

  if ext == "py" then
    cmd = "python " .. file
  elseif ext == "sh" then
    cmd = "bash " .. file
  else
    print("Tipo de archivo no soportado: " .. ext)
    return
  end
  vim.cmd("terminal " .. cmd)
end

vim.api.nvim_create_user_command("RunFile", RunFile, {})

-- Alternar Copilot
vim.g.copilot_no_tab_map = true
vim.g.copilot_enabled = 0 -- empieza deshabilitado
function _G.CopilotToggle()
  if vim.g.copilot_enabled == 1 then
    vim.cmd("Copilot disable")
    vim.g.copilot_enabled = 0
    print("Copilot desactivado")
  else
    vim.cmd("Copilot enable")
    vim.g.copilot_enabled = 1
    print("Copilot activado")
  end
end

------------------------------------------------------------
-- Keymaps
------------------------------------------------------------
vim.g.mapleader = " " -- espacio tecla líder
local map = vim.keymap.set
local opts = { silent = true, noremap = true }

-- Cerrar sin guardar
map("n", "<leader>q", ":q!<CR>", opts)
-- Guardar
map("n", "<leader>w", ":silent w<CR>", opts)

-- Scroll
map("n", "<C-k>", "3<C-y>", opts)
map("n", "<C-j>", "3<C-e>", opts)

-- Final de linea en insertar
map('i', '<S-Tab>', '<Esc>A')

-- Mover líneas
map("n", "<A-j>", ":m .+1<CR>==", { silent = true })
map("n", "<A-k>", ":m .-2<CR>==", { silent = true })
map("v", "<A-j>", ":m '>+1<CR>gv=gv", { silent = true })
map("v", "<A-k>", ":m '<-2<CR>gv=gv", { silent = true })

-- Cambiar buffer
map("n", "<leader>n", ":bnext<CR>", opts)
map("n", "<leader>p", ":bprevious<CR>", opts)
map("n", "<leader>x", ":bdelete<CR>", opts)

-- Oil
map("n", "-", "<CMD>Oil<CR>")  -- (buffer de los archivos, para crear, borrar, cambiar nombre...)

-- Ejecutar archivo actual
map("n", "<leader>r", ":RunFile<CR>", opts)

-- Copilot
map("n", "<leader>i", ":lua CopilotToggle()<CR>", opts)

vim.api.nvim_set_keymap( "i", "<C-l>", 'copilot#Accept("<CR>")', { expr = true, silent = true })  -- Aceptar sugerencia con Ctrl+l

-- Scroll horizontal
map("n", "<C-ScrollWheelUp>", "8zh")
map("n", "<C-ScrollWheelDown>", "8zl")

-- Portapapeles
vim.keymap.set("v", "<C-c>", '"+y', { desc = "Copiar al portapapeles" }) 


-- toggle LSP
local lsp_enabled = true

vim.keymap.set("n", "<leader>l", function()
    lsp_enabled = not lsp_enabled

    if lsp_enabled then
        vim.lsp.enable(vim.api.nvim_get_option_value("filetype", {}), true)
        print("LSP enabled")
    else
        vim.lsp.stop_client(vim.lsp.get_clients())
        print("LSP disabled")
    end
end, { desc = "Toggle LSP" })

------------------------------------------------------------
-- Tema y colores
------------------------------------------------------------
vim.opt.termguicolors = true

vim.g.molokai_original = 0

vim.cmd("source $HOME/.config/nvim/colors/theme.vim")  -- Tema (se cambia desde script)

-- Colores -> :Inspect para ver los highlights de lo seleccionado

vim.pack.add(require("plugins.plugins")) -- Instalacion
require("plugins.plugins-conf") -- Configuración de plugins
