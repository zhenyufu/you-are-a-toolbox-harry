return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        -- Applies hidden files globally across most pickers
        hidden = true,
        sources = {
          -- Ensures the file finder picker (<leader><leader> or <leader>ff) includes hidden files
          files = { hidden = true },
          -- Ensures the explorer (<leader>e or <leader>E) displays hidden files
          explorer = { hidden = true },
        },
      },
    },
  },
}
