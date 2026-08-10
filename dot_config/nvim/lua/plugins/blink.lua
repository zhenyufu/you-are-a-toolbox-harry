return {
  {
    "saghen/blink.cmp",
    optional = true,
    opts = {
      completion = {
        list = {
          selection = {
            preselect = false, -- Prevent enter from accepting the first suggestion automatically
            auto_insert = true,
          },
        },
      },
    },
  },
}
