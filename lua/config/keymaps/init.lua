require("config.keymaps.shared")

if vim.env.NVIM_STANDARD == "1" then
  require("config.keymaps.standard")
else
  require("config.keymaps.gallium36")
end
