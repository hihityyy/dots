local function fix(config)
  if config and config.border == "rounded" then
    config.border = "single"
  end
  return config
end

local open_win = vim.api.nvim_open_win
vim.api.nvim_open_win = function(buf, enter, config)
  return open_win(buf, enter, fix(config))
end

local set_config = vim.api.nvim_win_set_config
vim.api.nvim_win_set_config = function(win, config)
  return set_config(win, fix(config))
end

return {}
