local Config = require("itachi.config")
local Groups = require("itachi.groups")

local base = { "base", "kinds", "semantic_tokens", "treesitter" }

before_each(function()
  Config.setup()
end)

describe("group config", function()
  it("does base", function()
    local opts = Config.extend({ plugins = { all = false, auto = false } })
    local all = {}
    for _, name in ipairs(base) do
      all[name] = true
    end
    local colors = require("itachi.colors").setup(opts)
    local _, groups = Groups.setup(colors, opts)
    assert.same(all, groups)
  end)
end)
