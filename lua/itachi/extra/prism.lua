local M = {}

--- @param colors ColorScheme
function M.generate(colors)
  return string.format(
    [[
// Itachi PrismJS Theme

code[class*="language-"],
pre[class*="language-"] {
  color: %s;
  background: %s;
}

.token.comment,
.token.prolog,
.token.doctype,
.token.cdata {
  color: %s;
}

.token.punctuation {
  color: %s;
}

.token.property,
.token.tag,
.token.constant,
.token.symbol,
.token.deleted {
  color: %s;
}

.token.boolean,
.token.number {
  color: %s;
}

.token.selector,
.token.attr-name,
.token.string,
.token.char,
.token.builtin,
.token.inserted {
  color: %s;
}

.token.operator,
.token.entity,
.token.url,
.language-css .token.string,
.style .token.string {
  color: %s;
}

.token.atrule,
.token.attr-value,
.token.keyword {
  color: %s;
}

.token.function,
.token.class-name {
  color: %s;
}

.token.regex,
.token.important,
.token.variable {
  color: %s;
}
]],
    colors.fg,
    colors.bg,
    colors.comment,
    colors.fg_dark,
    colors.red,
    colors.orange,
    colors.green,
    colors.blue5,
    colors.purple,
    colors.blue1,
    colors.yellow
  )
end

return M
