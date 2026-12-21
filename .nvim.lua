vim.pack.add({ "https://github.com/jedrzejboczar/devcontainers.nvim" })
vim.lsp.config("clangd", { cmd = require("devcontainers").lsp_cmd(vim.lsp.config.clangd.cmd) })
