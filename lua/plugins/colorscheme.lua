local black_bg = false

local function catppuccin_opts()
  return {
    flavour = "mocha",
    -- base is the main background.
    color_overrides = (black_bg and { mocha = { base = "#000000" } }) or {},
  }
end

local function onedark_colors()
  -- bg0 is the main background; "black" is a darker accent color, not the background.
  return (black_bg and { bg0 = "#000000" }) or {}
end

vim.api.nvim_create_user_command("BgBlackToggle", function()
  black_bg = not black_bg
  -- Both plugins read their options only at setup, so update them before reapplying.
  -- update catppuccin cache
  require("catppuccin").setup(catppuccin_opts())
  -- onedark's setup() deep-merges and could not remove bg0: replace the table instead.
  require("onedark").set_options("colors", onedark_colors())
  -- Fire the ColorScheme event
  vim.cmd.colorscheme(vim.g.colors_name)
end, { desc = "Toggle a #000000 background for catppuccin and onedark" })

-- All colorschemes load at startup so `:colorscheme <Tab>` lists them.
-- Loading only runs setup(); the active one is applied in core/colorscheme.lua.
return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    opts = catppuccin_opts(),
  },
  { "scottmckendry/cyberdream.nvim", lazy = false },
  { "p00f/alabaster.nvim", lazy = false },
  { "folke/tokyonight.nvim", lazy = false, opts = {} },
  {
    "navarasu/onedark.nvim",
    lazy = false,
    config = function()
      require("onedark").setup({
        style = "deep",
        colors = onedark_colors(),
        -- transparent = "true",
      })
    end,
  },
}
