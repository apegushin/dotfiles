return {
  {
    "apegushin/onedark.nvim",
    -- overrides `require("apegushin/onedark").setup(...)`
    opts = function(_, opts)
      opts.code_style = {
        comments = 'none',
      }
    end,
  },
}
