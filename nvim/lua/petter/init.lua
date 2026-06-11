require("petter.set")
require("petter.remap")
require("petter.lazy_init")
--
-- Compatibility fix for Neovim 0.10+
if not vim.treesitter.language.ft_to_lang then
  vim.treesitter.language.ft_to_lang = function(ft)
    return ft
  end
end
