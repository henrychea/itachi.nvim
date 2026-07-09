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

describe("loading respects style", function()
  it("loads dark when auto is off", function()
    vim.o.background = "light"
    Init.load({ style = "dark", auto = false })
    assert.same("dark", vim.o.background)
    assert.same("itachi", vim.g.colors_name)
  end)

  it("loads light when auto is off", function()
    vim.o.background = "dark"
    Init.load({ style = "light", auto = false })
    assert.same("light", vim.o.background)
    assert.same("itachi", vim.g.colors_name)
  end)
end)

describe("auto mode", function()
  it("loads without error when auto is on", function()
    Init.load({ auto = true })
    assert.same("itachi", vim.g.colors_name)
    -- vim.o.background matches OS theme
    assert.is_not_nil(vim.o.background)
  end)
end)
