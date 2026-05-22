local Config = require("itachi.config")
local Init = require("itachi")

before_each(function()
  vim.o.background = "dark"
  vim.cmd.colorscheme("default")
  Config.setup()
end)

it("did proper init", function()
  assert.same("default", vim.g.colors_name)
  assert.same("dark", vim.o.background)
end)

describe("loading is dark-only", function()
  it("loads dark", function()
    vim.o.background = "dark"
    vim.cmd.colorscheme("itachi")
    assert.same("dark", vim.o.background)
    assert.same("itachi", vim.g.colors_name)
  end)

  it("forces dark from light", function()
    vim.o.background = "light"
    vim.cmd.colorscheme("itachi")
    assert.same("dark", vim.o.background)
    assert.same("itachi", vim.g.colors_name)
  end)
end)
