return {
  -- 1. Servidor de lenguaje (LSP) para Typst
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        tinymist = {
          settings = {
            exportPdf = "onType", -- o "onSave" / "never" si prefieres exportar manualmente
            outputPath = "$root/$dir/$name",
            formatterMode = "typstyle",
          },
        },
      },
    },
  },

  -- 2. Previsualización en vivo en el navegador
  {
    "chomosuke/typst-preview.nvim",
    ft = "typst",
    version = "1.*",
    opts = {
      dependencies_bin = {
        ["tinymist"] = "tinymist",
      },
    },
    keys = {
      {
        "<leader>tp",
        "<cmd>TypstPreviewToggle<cr>",
        ft = "typst",
        desc = "Alternar previsualización de Typst",
      },
    },
  },
}
