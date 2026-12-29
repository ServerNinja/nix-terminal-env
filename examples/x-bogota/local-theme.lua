-- This machine uses X Bogota regardless of desktop appearance.
vim.api.nvim_create_autocmd("VimEnter", {
  once = true,
  callback = function()
    local auto = package.loaded["auto-dark-mode"]
    if auto then
      auto.disable()
      -- An initial desktop query may still be in flight at VimEnter.
      local function ignore() end
      auto.setup({ set_dark_mode = ignore, set_light_mode = ignore })
      auto.disable()
    end
    vim.cmd.colorscheme("x-bogota")
  end,
})
