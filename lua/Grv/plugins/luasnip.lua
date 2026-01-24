return {
  "L3MON4D3/LuaSnip",
  dependencies = { "rafamadriz/friendly-snippets" },
  config = function()
    local ls = require("luasnip")

    -- Load your custom snippets
    require("luasnip.loaders.from_lua").lazy_load({
      paths = vim.fn.stdpath("config") .. "/lua/Grv/snippets",
    })

    -- (Optional but recommended)
    ls.config.set_config({
      history = true,
      updateevents = "TextChanged,TextChangedI",
    })
  end,
}
