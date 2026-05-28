local colors = {
  _name = "itachi_light",
  _repo_url = "https://github.com/monkedevlife/itachi.nvim",
  _style = "light",
  bg = "#F5F0EB",
  bg_dark = "#EAE3DC",
  bg_dark1 = "#EAE3DC",
  bg_float = "#EAE3DC",
  bg_highlight = "#E0D8D0",
  bg_popup = "#EAE3DC",
  bg_search = "#beb6af",
  bg_sidebar = "#EAE3DC",
  bg_statusline = "#EAE3DC",
  bg_visual = "#F0E0D8",
  black = "#1A1512",
  blue = "#5A6A7A",
  blue0 = "#C04050",
  blue1 = "#6A7A8A",
  blue2 = "#8A9AAA",
  blue5 = "#4A5A6A",
  blue6 = "#D09070",
  blue7 = "#D0C8C0",
  border = "#D5CEC7",
  border_highlight = "#C04050",
  comment = "#9A9590",
  cyan = "#6A8A8A",
  dark3 = "#B0A8A0",
  dark5 = "#9A9590",
  delta = {
    add = "#afbba3",
    delete = "#dd9aa0"
  },
  diff = {
    add = "#ced3c3",
    change = "#efeae5",
    delete = "#dabbbb",
    text = "#D0C8C0"
  },
  error = "#C03045",
  fg = "#2A2420",
  fg_dark = "#6B5F58",
  fg_float = "#2A2420",
  fg_gutter = "#B0A8A0",
  fg_sidebar = "#6B5F58",
  fg_visual = "#6B5F58",
  git = {
    add = "#5A7A4A",
    change = "#7A6A8A",
    delete = "#B02035",
    ignore = "#B0A8A0"
  },
  green = "#5A7A4A",
  green1 = "#6A8A5A",
  green2 = "#6A8A8A",
  hint = "#6A8A8A",
  info = "#8A9AAA",
  magenta = "#8A5A6A",
  magenta2 = "#A06070",
  none = "NONE",
  orange = "#C05030",
  orange1 = "#D09070",
  purple = "#7A5A6A",
  rainbow = { "#B02035", "#C05030", "#B08060", "#5A7A4A", "#5A7A7A", "#6A8A8A", "#6A7A8A", "#7A5A6A" },
  red = "#B02035",
  red1 = "#C03045",
  red2 = "#8A1A2A",
  teal = "#5A7A7A",
  terminal = {
    black = "#1A1512",
    black_bright = "#A0A8B0",
    blue = "#5A6A7A",
    blue_bright = "#ced2d7",
    cyan = "#6A8A8A",
    cyan_bright = "#d2dcdc",
    green = "#5A7A4A",
    green_bright = "#ced7c9",
    magenta = "#8A5A6A",
    magenta_bright = "#dcced2",
    red = "#B02035",
    red_bright = "#e7bcc2",
    white = "#6B5F58",
    white_bright = "#2A2420",
    yellow = "#B08060",
    yellow_bright = "#e7d9cf"
  },
  terminal_black = "#A0A8B0",
  todo = "#5A6A7A",
  warning = "#C05030",
  white = "#FDF8F3",
  yellow = "#B08060"
}

local highlights = {
  ["@annotation"] = "PreProc",
  ["@attribute"] = "PreProc",
  ["@boolean"] = "Boolean",
  ["@character"] = "Character",
  ["@character.printf"] = "SpecialChar",
  ["@character.special"] = "SpecialChar",
  ["@comment"] = "Comment",
  ["@comment.error"] = {
    fg = "#C03045"
  },
  ["@comment.hint"] = {
    fg = "#6A8A8A"
  },
  ["@comment.info"] = {
    fg = "#8A9AAA"
  },
  ["@comment.note"] = {
    fg = "#6A8A8A"
  },
  ["@comment.todo"] = {
    fg = "#5A6A7A"
  },
  ["@comment.warning"] = {
    fg = "#C05030"
  },
  ["@constant"] = "Constant",
  ["@constant.builtin"] = "Special",
  ["@constant.macro"] = "Define",
  ["@constructor"] = {
    fg = "#A06070"
  },
  ["@constructor.tsx"] = {
    fg = "#8A9AAA"
  },
  ["@diff.delta"] = "DiffChange",
  ["@diff.minus"] = "DiffDelete",
  ["@diff.plus"] = "DiffAdd",
  ["@function"] = "Function",
  ["@function.builtin"] = "Special",
  ["@function.call"] = "@function",
  ["@function.macro"] = "Macro",
  ["@function.method"] = "Function",
  ["@function.method.call"] = "@function.method",
  ["@keyword"] = {
    fg = "#B02035",
    italic = true
  },
  ["@keyword.conditional"] = "Conditional",
  ["@keyword.coroutine"] = "@keyword",
  ["@keyword.debug"] = "Debug",
  ["@keyword.directive"] = "PreProc",
  ["@keyword.directive.define"] = "Define",
  ["@keyword.exception"] = "Exception",
  ["@keyword.function"] = {
    fg = "#8A1A2A"
  },
  ["@keyword.import"] = "Include",
  ["@keyword.operator"] = "@operator",
  ["@keyword.repeat"] = "Repeat",
  ["@keyword.return"] = "@keyword",
  ["@keyword.storage"] = "StorageClass",
  ["@label"] = {
    fg = "#8A9AAA"
  },
  ["@lsp.type.boolean"] = "@boolean",
  ["@lsp.type.builtinType"] = "@type.builtin",
  ["@lsp.type.comment"] = "@comment",
  ["@lsp.type.decorator"] = "@attribute",
  ["@lsp.type.deriveHelper"] = "@attribute",
  ["@lsp.type.enum"] = "@type",
  ["@lsp.type.enumMember"] = "@constant",
  ["@lsp.type.escapeSequence"] = "@string.escape",
  ["@lsp.type.formatSpecifier"] = "@markup.list",
  ["@lsp.type.generic"] = "@variable",
  ["@lsp.type.interface"] = {
    fg = "#57606a"
  },
  ["@lsp.type.keyword"] = "@keyword",
  ["@lsp.type.lifetime"] = "@keyword.storage",
  ["@lsp.type.namespace"] = "@module",
  ["@lsp.type.namespace.python"] = "@variable",
  ["@lsp.type.number"] = "@number",
  ["@lsp.type.operator"] = "@operator",
  ["@lsp.type.parameter"] = "@variable.parameter",
  ["@lsp.type.property"] = "@property",
  ["@lsp.type.selfKeyword"] = "@variable.builtin",
  ["@lsp.type.selfTypeKeyword"] = "@variable.builtin",
  ["@lsp.type.string"] = "@string",
  ["@lsp.type.typeAlias"] = "@type.definition",
  ["@lsp.type.unresolvedReference"] = {
    sp = "#C03045",
    undercurl = true
  },
  ["@lsp.type.variable"] = {},
  ["@lsp.typemod.class.defaultLibrary"] = "@type.builtin",
  ["@lsp.typemod.enum.defaultLibrary"] = "@type.builtin",
  ["@lsp.typemod.enumMember.defaultLibrary"] = "@constant.builtin",
  ["@lsp.typemod.function.defaultLibrary"] = "@function.builtin",
  ["@lsp.typemod.keyword.async"] = "@keyword.coroutine",
  ["@lsp.typemod.keyword.injected"] = "@keyword",
  ["@lsp.typemod.macro.defaultLibrary"] = "@function.builtin",
  ["@lsp.typemod.method.defaultLibrary"] = "@function.builtin",
  ["@lsp.typemod.operator.injected"] = "@operator",
  ["@lsp.typemod.string.injected"] = "@string",
  ["@lsp.typemod.struct.defaultLibrary"] = "@type.builtin",
  ["@lsp.typemod.type.defaultLibrary"] = {
    fg = "#86929d"
  },
  ["@lsp.typemod.typeAlias.defaultLibrary"] = {
    fg = "#86929d"
  },
  ["@lsp.typemod.variable.callable"] = "@function",
  ["@lsp.typemod.variable.defaultLibrary"] = "@variable.builtin",
  ["@lsp.typemod.variable.injected"] = "@variable",
  ["@lsp.typemod.variable.static"] = "@constant",
  ["@markup"] = "@none",
  ["@markup.emphasis"] = {
    italic = true
  },
  ["@markup.environment"] = "Macro",
  ["@markup.environment.name"] = "Type",
  ["@markup.heading"] = "Title",
  ["@markup.heading.1.markdown"] = {
    bg = "#eedbd9",
    bold = true,
    fg = "#B02035"
  },
  ["@markup.heading.2.markdown"] = {
    bg = "#f0e0d8",
    bold = true,
    fg = "#C05030"
  },
  ["@markup.heading.3.markdown"] = {
    bg = "#eee5dd",
    bold = true,
    fg = "#B08060"
  },
  ["@markup.heading.4.markdown"] = {
    bg = "#e6e4db",
    bold = true,
    fg = "#5A7A4A"
  },
  ["@markup.heading.5.markdown"] = {
    bg = "#e6e4e0",
    bold = true,
    fg = "#5A7A7A"
  },
  ["@markup.heading.6.markdown"] = {
    bg = "#e7e6e1",
    bold = true,
    fg = "#6A8A8A"
  },
  ["@markup.heading.7.markdown"] = {
    bg = "#e7e4e1",
    bold = true,
    fg = "#6A7A8A"
  },
  ["@markup.heading.8.markdown"] = {
    bg = "#e9e1de",
    bold = true,
    fg = "#7A5A6A"
  },
  ["@markup.italic"] = {
    italic = true
  },
  ["@markup.link"] = {
    fg = "#5A7A7A"
  },
  ["@markup.link.label"] = "SpecialChar",
  ["@markup.link.label.symbol"] = "Identifier",
  ["@markup.link.url"] = "Underlined",
  ["@markup.list"] = {
    fg = "#4A5A6A"
  },
  ["@markup.list.checked"] = {
    fg = "#6A8A5A"
  },
  ["@markup.list.markdown"] = {
    bold = true,
    fg = "#C05030"
  },
  ["@markup.list.unchecked"] = {
    fg = "#8A9AAA"
  },
  ["@markup.math"] = "Special",
  ["@markup.raw"] = "String",
  ["@markup.raw.markdown_inline"] = {
    bg = "#A0A8B0",
    fg = "#6A7A8A"
  },
  ["@markup.strikethrough"] = {
    strikethrough = true
  },
  ["@markup.strong"] = {
    bold = true
  },
  ["@markup.underline"] = {
    underline = true
  },
  ["@module"] = "Include",
  ["@module.builtin"] = {
    fg = "#B02035"
  },
  ["@namespace.builtin"] = "@variable.builtin",
  ["@none"] = {},
  ["@number"] = "Number",
  ["@number.float"] = "Float",
  ["@operator"] = {
    fg = "#4A5A6A"
  },
  ["@property"] = {
    fg = "#6A8A8A"
  },
  ["@punctuation.bracket"] = {
    fg = "#6B5F58"
  },
  ["@punctuation.delimiter"] = {
    fg = "#4A5A6A"
  },
  ["@punctuation.special"] = {
    fg = "#4A5A6A"
  },
  ["@punctuation.special.markdown"] = {
    fg = "#C05030"
  },
  ["@string"] = "String",
  ["@string.documentation"] = {
    fg = "#B08060"
  },
  ["@string.escape"] = {
    fg = "#A06070"
  },
  ["@string.regexp"] = {
    fg = "#8A9AAA"
  },
  ["@tag"] = "Label",
  ["@tag.attribute"] = "@property",
  ["@tag.delimiter"] = "Delimiter",
  ["@tag.delimiter.tsx"] = {
    fg = "#949da7"
  },
  ["@tag.javascript"] = {
    fg = "#B02035"
  },
  ["@tag.tsx"] = {
    fg = "#B02035"
  },
  ["@type"] = "Type",
  ["@type.builtin"] = {
    fg = "#9da9b6"
  },
  ["@type.definition"] = "Typedef",
  ["@type.qualifier"] = "@keyword",
  ["@variable"] = {
    fg = "#2A2420"
  },
  ["@variable.builtin"] = {
    fg = "#8A1A2A"
  },
  ["@variable.member"] = {
    fg = "#6A8A8A"
  },
  ["@variable.parameter"] = {
    fg = "#C05030"
  },
  ["@variable.parameter.builtin"] = {
    fg = "#ca6b4f"
  },
  ALEErrorSign = {
    fg = "#C03045"
  },
  ALEWarningSign = {
    fg = "#C05030"
  },
  AerialArrayIcon = "LspKindArray",
  AerialBooleanIcon = "LspKindBoolean",
  AerialClassIcon = "LspKindClass",
  AerialColorIcon = "LspKindColor",
  AerialConstantIcon = "LspKindConstant",
  AerialConstructorIcon = "LspKindConstructor",
  AerialEnumIcon = "LspKindEnum",
  AerialEnumMemberIcon = "LspKindEnumMember",
  AerialEventIcon = "LspKindEvent",
  AerialFieldIcon = "LspKindField",
  AerialFileIcon = "LspKindFile",
  AerialFolderIcon = "LspKindFolder",
  AerialFunctionIcon = "LspKindFunction",
  AerialGuide = {
    fg = "#B0A8A0"
  },
  AerialInterfaceIcon = "LspKindInterface",
  AerialKeyIcon = "LspKindKey",
  AerialKeywordIcon = "LspKindKeyword",
  AerialLine = "LspInlayHint",
  AerialMethodIcon = "LspKindMethod",
  AerialModuleIcon = "LspKindModule",
  AerialNamespaceIcon = "LspKindNamespace",
  AerialNormal = {
    bg = "NONE",
    fg = "#2A2420"
  },
  AerialNullIcon = "LspKindNull",
  AerialNumberIcon = "LspKindNumber",
  AerialObjectIcon = "LspKindObject",
  AerialOperatorIcon = "LspKindOperator",
  AerialPackageIcon = "LspKindPackage",
  AerialPropertyIcon = "LspKindProperty",
  AerialReferenceIcon = "LspKindReference",
  AerialSnippetIcon = "LspKindSnippet",
  AerialStringIcon = "LspKindString",
  AerialStructIcon = "LspKindStruct",
  AerialTextIcon = "LspKindText",
  AerialTypeParameterIcon = "LspKindTypeParameter",
  AerialUnitIcon = "LspKindUnit",
  AerialValueIcon = "LspKindValue",
  AerialVariableIcon = "LspKindVariable",
  AlphaButtons = {
    fg = "#6A8A8A"
  },
  AlphaFooter = {
    fg = "#6A7A8A"
  },
  AlphaHeader = {
    fg = "#5A6A7A"
  },
  AlphaHeaderLabel = {
    fg = "#C05030"
  },
  AlphaShortcut = {
    fg = "#C05030"
  },
  BlinkCmpDoc = {
    bg = "#EAE3DC",
    fg = "#2A2420"
  },
  BlinkCmpDocBorder = {
    bg = "#EAE3DC",
    fg = "#C04050"
  },
  BlinkCmpGhostText = {
    fg = "#A0A8B0"
  },
  BlinkCmpKindArray = "LspKindArray",
  BlinkCmpKindBoolean = "LspKindBoolean",
  BlinkCmpKindClass = "LspKindClass",
  BlinkCmpKindCodeium = {
    bg = "NONE",
    fg = "#5A7A7A"
  },
  BlinkCmpKindColor = "LspKindColor",
  BlinkCmpKindConstant = "LspKindConstant",
  BlinkCmpKindConstructor = "LspKindConstructor",
  BlinkCmpKindCopilot = {
    bg = "NONE",
    fg = "#5A7A7A"
  },
  BlinkCmpKindDefault = {
    bg = "NONE",
    fg = "#6B5F58"
  },
  BlinkCmpKindEnum = "LspKindEnum",
  BlinkCmpKindEnumMember = "LspKindEnumMember",
  BlinkCmpKindEvent = "LspKindEvent",
  BlinkCmpKindField = "LspKindField",
  BlinkCmpKindFile = "LspKindFile",
  BlinkCmpKindFolder = "LspKindFolder",
  BlinkCmpKindFunction = "LspKindFunction",
  BlinkCmpKindInterface = "LspKindInterface",
  BlinkCmpKindKey = "LspKindKey",
  BlinkCmpKindKeyword = "LspKindKeyword",
  BlinkCmpKindMethod = "LspKindMethod",
  BlinkCmpKindModule = "LspKindModule",
  BlinkCmpKindNamespace = "LspKindNamespace",
  BlinkCmpKindNull = "LspKindNull",
  BlinkCmpKindNumber = "LspKindNumber",
  BlinkCmpKindObject = "LspKindObject",
  BlinkCmpKindOperator = "LspKindOperator",
  BlinkCmpKindPackage = "LspKindPackage",
  BlinkCmpKindProperty = "LspKindProperty",
  BlinkCmpKindReference = "LspKindReference",
  BlinkCmpKindSnippet = "LspKindSnippet",
  BlinkCmpKindString = "LspKindString",
  BlinkCmpKindStruct = "LspKindStruct",
  BlinkCmpKindSupermaven = {
    bg = "NONE",
    fg = "#5A7A7A"
  },
  BlinkCmpKindTabNine = {
    bg = "NONE",
    fg = "#5A7A7A"
  },
  BlinkCmpKindText = "LspKindText",
  BlinkCmpKindTypeParameter = "LspKindTypeParameter",
  BlinkCmpKindUnit = "LspKindUnit",
  BlinkCmpKindValue = "LspKindValue",
  BlinkCmpKindVariable = "LspKindVariable",
  BlinkCmpLabel = {
    bg = "NONE",
    fg = "#2A2420"
  },
  BlinkCmpLabelDeprecated = {
    bg = "NONE",
    fg = "#B0A8A0",
    strikethrough = true
  },
  BlinkCmpLabelMatch = {
    bg = "NONE",
    fg = "#6A7A8A"
  },
  BlinkCmpMenu = {
    bg = "#EAE3DC",
    fg = "#2A2420"
  },
  BlinkCmpMenuBorder = {
    bg = "#EAE3DC",
    fg = "#C04050"
  },
  BlinkCmpSignatureHelp = {
    bg = "#EAE3DC",
    fg = "#2A2420"
  },
  BlinkCmpSignatureHelpBorder = {
    bg = "#EAE3DC",
    fg = "#C04050"
  },
  Bold = {
    bold = true,
    fg = "#2A2420"
  },
  BufferAlternate = {
    bg = "#B0A8A0",
    fg = "#2A2420"
  },
  BufferAlternateADDED = {
    bg = "#B0A8A0",
    fg = "#5A7A4A"
  },
  BufferAlternateCHANGED = {
    bg = "#B0A8A0",
    fg = "#7A6A8A"
  },
  BufferAlternateDELETED = {
    bg = "#B0A8A0",
    fg = "#B02035"
  },
  BufferAlternateERROR = {
    bg = "#B0A8A0",
    fg = "#C03045"
  },
  BufferAlternateHINT = {
    bg = "#B0A8A0",
    fg = "#6A8A8A"
  },
  BufferAlternateINFO = {
    bg = "#B0A8A0",
    fg = "#8A9AAA"
  },
  BufferAlternateIndex = {
    bg = "#B0A8A0",
    fg = "#8A9AAA"
  },
  BufferAlternateMod = {
    bg = "#B0A8A0",
    fg = "#C05030"
  },
  BufferAlternateSign = {
    bg = "#B0A8A0",
    fg = "#8A9AAA"
  },
  BufferAlternateTarget = {
    bg = "#B0A8A0",
    fg = "#B02035"
  },
  BufferAlternateWARN = {
    bg = "#B0A8A0",
    fg = "#C05030"
  },
  BufferCurrent = {
    bg = "#F5F0EB",
    fg = "#2A2420"
  },
  BufferCurrentADDED = {
    bg = "#F5F0EB",
    fg = "#5A7A4A"
  },
  BufferCurrentCHANGED = {
    bg = "#F5F0EB",
    fg = "#7A6A8A"
  },
  BufferCurrentDELETED = {
    bg = "#F5F0EB",
    fg = "#B02035"
  },
  BufferCurrentERROR = {
    bg = "#F5F0EB",
    fg = "#C03045"
  },
  BufferCurrentHINT = {
    bg = "#F5F0EB",
    fg = "#6A8A8A"
  },
  BufferCurrentINFO = {
    bg = "#F5F0EB",
    fg = "#8A9AAA"
  },
  BufferCurrentIndex = {
    bg = "#F5F0EB",
    fg = "#8A9AAA"
  },
  BufferCurrentMod = {
    bg = "#F5F0EB",
    fg = "#C05030"
  },
  BufferCurrentSign = {
    bg = "#F5F0EB",
    fg = "#F5F0EB"
  },
  BufferCurrentTarget = {
    bg = "#F5F0EB",
    fg = "#B02035"
  },
  BufferCurrentWARN = {
    bg = "#F5F0EB",
    fg = "#C05030"
  },
  BufferInactive = {
    bg = "#ede6e0",
    fg = "#877c75"
  },
  BufferInactiveADDED = {
    bg = "#ede6e0",
    fg = "#79926a"
  },
  BufferInactiveCHANGED = {
    bg = "#ede6e0",
    fg = "#93859d"
  },
  BufferInactiveDELETED = {
    bg = "#ede6e0",
    fg = "#be4a59"
  },
  BufferInactiveERROR = {
    bg = "#ede6e0",
    fg = "#cb5666"
  },
  BufferInactiveHINT = {
    bg = "#ede6e0",
    fg = "#869e9d"
  },
  BufferInactiveINFO = {
    bg = "#ede6e0",
    fg = "#9fabb7"
  },
  BufferInactiveIndex = {
    bg = "#ede6e0",
    fg = "#B0A8A0"
  },
  BufferInactiveMod = {
    bg = "#ede6e0",
    fg = "#cb7055"
  },
  BufferInactiveSign = {
    bg = "#ede6e0",
    fg = "#F5F0EB"
  },
  BufferInactiveTarget = {
    bg = "#ede6e0",
    fg = "#B02035"
  },
  BufferInactiveWARN = {
    bg = "#ede6e0",
    fg = "#cb7055"
  },
  BufferLineIndicatorSelected = {
    fg = "#7A6A8A"
  },
  BufferOffset = {
    bg = "#EAE3DC",
    fg = "#6B5F58"
  },
  BufferTabpageFill = {
    bg = "#e4ddd5",
    fg = "#6B5F58"
  },
  BufferTabpages = {
    bg = "#EAE3DC",
    fg = "NONE"
  },
  BufferVisible = {
    bg = "#EAE3DC",
    fg = "#2A2420"
  },
  BufferVisibleADDED = {
    bg = "#EAE3DC",
    fg = "#5A7A4A"
  },
  BufferVisibleCHANGED = {
    bg = "#EAE3DC",
    fg = "#7A6A8A"
  },
  BufferVisibleDELETED = {
    bg = "#EAE3DC",
    fg = "#B02035"
  },
  BufferVisibleERROR = {
    bg = "#EAE3DC",
    fg = "#C03045"
  },
  BufferVisibleHINT = {
    bg = "#EAE3DC",
    fg = "#6A8A8A"
  },
  BufferVisibleINFO = {
    bg = "#EAE3DC",
    fg = "#8A9AAA"
  },
  BufferVisibleIndex = {
    bg = "#EAE3DC",
    fg = "#8A9AAA"
  },
  BufferVisibleMod = {
    bg = "#EAE3DC",
    fg = "#C05030"
  },
  BufferVisibleSign = {
    bg = "#EAE3DC",
    fg = "#8A9AAA"
  },
  BufferVisibleTarget = {
    bg = "#EAE3DC",
    fg = "#B02035"
  },
  BufferVisibleWARN = {
    bg = "#EAE3DC",
    fg = "#C05030"
  },
  Character = {
    fg = "#5A7A4A"
  },
  CmpDocumentation = {
    bg = "#EAE3DC",
    fg = "#2A2420"
  },
  CmpDocumentationBorder = {
    bg = "#EAE3DC",
    fg = "#C04050"
  },
  CmpGhostText = {
    fg = "#A0A8B0"
  },
  CmpItemAbbr = {
    bg = "NONE",
    fg = "#2A2420"
  },
  CmpItemAbbrDeprecated = {
    bg = "NONE",
    fg = "#B0A8A0",
    strikethrough = true
  },
  CmpItemAbbrMatch = {
    bg = "NONE",
    fg = "#6A7A8A"
  },
  CmpItemAbbrMatchFuzzy = {
    bg = "NONE",
    fg = "#6A7A8A"
  },
  CmpItemKindArray = "LspKindArray",
  CmpItemKindBoolean = "LspKindBoolean",
  CmpItemKindClass = "LspKindClass",
  CmpItemKindColor = "LspKindColor",
  CmpItemKindConstant = "LspKindConstant",
  CmpItemKindConstructor = "LspKindConstructor",
  CmpItemKindDefault = {
    bg = "NONE",
    fg = "#6B5F58"
  },
  CmpItemKindEnum = "LspKindEnum",
  CmpItemKindEnumMember = "LspKindEnumMember",
  CmpItemKindEvent = "LspKindEvent",
  CmpItemKindField = "LspKindField",
  CmpItemKindFile = "LspKindFile",
  CmpItemKindFolder = "LspKindFolder",
  CmpItemKindFunction = "LspKindFunction",
  CmpItemKindInterface = "LspKindInterface",
  CmpItemKindKey = "LspKindKey",
  CmpItemKindKeyword = "LspKindKeyword",
  CmpItemKindMethod = "LspKindMethod",
  CmpItemKindModule = "LspKindModule",
  CmpItemKindNamespace = "LspKindNamespace",
  CmpItemKindNull = "LspKindNull",
  CmpItemKindNumber = "LspKindNumber",
  CmpItemKindObject = "LspKindObject",
  CmpItemKindOperator = "LspKindOperator",
  CmpItemKindPackage = "LspKindPackage",
  CmpItemKindProperty = "LspKindProperty",
  CmpItemKindReference = "LspKindReference",
  CmpItemKindSnippet = "LspKindSnippet",
  CmpItemKindString = "LspKindString",
  CmpItemKindStruct = "LspKindStruct",
  CmpItemKindText = "LspKindText",
  CmpItemKindTypeParameter = "LspKindTypeParameter",
  CmpItemKindUnit = "LspKindUnit",
  CmpItemKindValue = "LspKindValue",
  CmpItemKindVariable = "LspKindVariable",
  CmpItemMenu = {
    bg = "NONE",
    fg = "#9A9590"
  },
  CodeBlock = {
    bg = "#EAE3DC"
  },
  CodeiumSuggestion = {
    fg = "#A0A8B0"
  },
  ColorColumn = {
    bg = "#1A1512"
  },
  Comment = {
    fg = "#9A9590",
    italic = true
  },
  ComplHint = {
    fg = "#A0A8B0"
  },
  Conceal = {
    fg = "#B0A8A0"
  },
  Constant = {
    fg = "#C05030"
  },
  CopilotAnnotation = {
    fg = "#A0A8B0"
  },
  CopilotSuggestion = {
    fg = "#A0A8B0"
  },
  CurSearch = "IncSearch",
  Cursor = {
    bg = "#2A2420",
    fg = "#F5F0EB"
  },
  CursorColumn = {
    bg = "#E0D8D0"
  },
  CursorIM = {
    bg = "#2A2420",
    fg = "#F5F0EB"
  },
  CursorLine = {
    bg = "#E0D8D0"
  },
  CursorLineNr = {
    bold = true,
    fg = "#B08060"
  },
  DapStoppedLine = {
    bg = "#f0e0d8"
  },
  DashboardDesc = {
    fg = "#6A8A8A"
  },
  DashboardFiles = {
    fg = "#5A6A7A"
  },
  DashboardFooter = {
    fg = "#6A7A8A"
  },
  DashboardHeader = {
    fg = "#5A6A7A"
  },
  DashboardIcon = {
    fg = "#6A8A8A"
  },
  DashboardKey = {
    fg = "#C05030"
  },
  DashboardMruIcon = {
    fg = "#7A5A6A"
  },
  DashboardMruTitle = {
    fg = "#6A8A8A"
  },
  DashboardProjectIcon = {
    fg = "#B08060"
  },
  DashboardProjectTitle = {
    fg = "#6A8A8A"
  },
  DashboardProjectTitleIcon = {
    fg = "#C05030"
  },
  DashboardShortCut = {
    fg = "#6A8A8A"
  },
  DashboardShortCutIcon = {
    fg = "#8A5A6A"
  },
  Debug = {
    fg = "#C05030"
  },
  DefinitionCount = {
    fg = "#7A5A6A"
  },
  DefinitionIcon = {
    fg = "#5A6A7A"
  },
  Delimiter = "Special",
  DiagnosticError = {
    fg = "#C03045"
  },
  DiagnosticHint = {
    fg = "#6A8A8A"
  },
  DiagnosticInfo = {
    fg = "#8A9AAA"
  },
  DiagnosticInformation = "DiagnosticInfo",
  DiagnosticUnderlineError = {
    sp = "#C03045",
    undercurl = true
  },
  DiagnosticUnderlineHint = {
    sp = "#6A8A8A",
    undercurl = true
  },
  DiagnosticUnderlineInfo = {
    sp = "#8A9AAA",
    undercurl = true
  },
  DiagnosticUnderlineWarn = {
    sp = "#C05030",
    undercurl = true
  },
  DiagnosticUnnecessary = {
    fg = "#A0A8B0"
  },
  DiagnosticVirtualTextError = {
    bg = "#f0ddda",
    fg = "#C03045"
  },
  DiagnosticVirtualTextHint = {
    bg = "#e7e6e1",
    fg = "#6A8A8A"
  },
  DiagnosticVirtualTextInfo = {
    bg = "#eae7e5",
    fg = "#8A9AAA"
  },
  DiagnosticVirtualTextWarn = {
    bg = "#f0e0d8",
    fg = "#C05030"
  },
  DiagnosticWarn = {
    fg = "#C05030"
  },
  DiagnosticWarning = "DiagnosticWarn",
  DiffAdd = {
    bg = "#ced3c3"
  },
  DiffChange = {
    bg = "#efeae5"
  },
  DiffDelete = {
    bg = "#dabbbb"
  },
  DiffText = {
    bg = "#D0C8C0"
  },
  Directory = {
    fg = "#8A9AAA"
  },
  EndOfBuffer = {
    fg = "#F5F0EB"
  },
  Error = {
    fg = "#C03045"
  },
  ErrorMsg = {
    fg = "#C03045"
  },
  FlashBackdrop = {
    fg = "#9A9590"
  },
  FlashLabel = {
    bg = "#A06070",
    bold = true,
    fg = "#2A2420"
  },
  FloatBorder = {
    bg = "#EAE3DC",
    fg = "#C04050"
  },
  FloatTitle = {
    bg = "#EAE3DC",
    fg = "#C04050"
  },
  FoldColumn = {
    bg = "#F5F0EB",
    fg = "#9A9590"
  },
  Folded = {
    bg = "#B0A8A0",
    fg = "#6A7A8A"
  },
  Foo = {
    bg = "#A06070",
    fg = "#2A2420"
  },
  Function = {
    fg = "#8A9AAA"
  },
  FzfLuaBorder = {
    bg = "#EAE3DC",
    fg = "#C04050"
  },
  FzfLuaCursor = "IncSearch",
  FzfLuaDirPart = {
    fg = "#6B5F58"
  },
  FzfLuaFilePart = "FzfLuaFzfNormal",
  FzfLuaFzfCursorLine = "Visual",
  FzfLuaFzfNormal = {
    fg = "#2A2420"
  },
  FzfLuaFzfPointer = {
    fg = "#A06070"
  },
  FzfLuaFzfSeparator = {
    bg = "#EAE3DC",
    fg = "#C05030"
  },
  FzfLuaHeaderBind = "@punctuation.special",
  FzfLuaHeaderText = "Title",
  FzfLuaNormal = {
    bg = "#EAE3DC",
    fg = "#2A2420"
  },
  FzfLuaPath = "Directory",
  FzfLuaPreviewTitle = {
    bg = "#EAE3DC",
    fg = "#C04050"
  },
  FzfLuaTitle = {
    bg = "#EAE3DC",
    fg = "#C05030"
  },
  GitGutterAdd = {
    fg = "#5A7A4A"
  },
  GitGutterAddLineNr = {
    fg = "#5A7A4A"
  },
  GitGutterChange = {
    fg = "#7A6A8A"
  },
  GitGutterChangeLineNr = {
    fg = "#7A6A8A"
  },
  GitGutterDelete = {
    fg = "#B02035"
  },
  GitGutterDeleteLineNr = {
    fg = "#B02035"
  },
  GitSignsAdd = {
    fg = "#5A7A4A"
  },
  GitSignsChange = {
    fg = "#7A6A8A"
  },
  GitSignsDelete = {
    fg = "#B02035"
  },
  GlyphPalette1 = {
    fg = "#C03045"
  },
  GlyphPalette2 = {
    fg = "#5A7A4A"
  },
  GlyphPalette3 = {
    fg = "#B08060"
  },
  GlyphPalette4 = {
    fg = "#5A6A7A"
  },
  GlyphPalette6 = {
    fg = "#6A8A5A"
  },
  GlyphPalette7 = {
    fg = "#2A2420"
  },
  GlyphPalette9 = {
    fg = "#B02035"
  },
  GrugFarHelpHeader = {
    fg = "#9A9590"
  },
  GrugFarHelpHeaderKey = {
    fg = "#6A8A8A"
  },
  GrugFarInputLabel = {
    fg = "#6A7A8A"
  },
  GrugFarInputPlaceholder = {
    fg = "#B0A8A0"
  },
  GrugFarResultsChangeIndicator = {
    fg = "#7A6A8A"
  },
  GrugFarResultsHeader = {
    fg = "#C05030"
  },
  GrugFarResultsLineColumn = {
    fg = "#B0A8A0"
  },
  GrugFarResultsLineNo = {
    fg = "#B0A8A0"
  },
  GrugFarResultsMatch = {
    bg = "#B02035",
    fg = "#1A1512"
  },
  GrugFarResultsStats = {
    fg = "#5A6A7A"
  },
  Headline = "Headline1",
  Headline1 = {
    bg = "#f2e6e2"
  },
  Headline2 = {
    bg = "#f2e8e2"
  },
  Headline3 = {
    bg = "#f2eae4"
  },
  Headline4 = {
    bg = "#edeae3"
  },
  Headline5 = {
    bg = "#edeae5"
  },
  Headline6 = {
    bg = "#eeebe6"
  },
  Headline7 = {
    bg = "#eeeae6"
  },
  Headline8 = {
    bg = "#efe9e5"
  },
  HopNextKey = {
    bold = true,
    fg = "#A06070"
  },
  HopNextKey1 = {
    bold = true,
    fg = "#8A9AAA"
  },
  HopNextKey2 = {
    fg = "#b5bcc4"
  },
  HopUnmatched = {
    fg = "#B0A8A0"
  },
  IblIndent = {
    fg = "#B0A8A0",
    nocombine = true
  },
  IblScope = {
    fg = "#6A7A8A",
    nocombine = true
  },
  Identifier = {
    fg = "#8A5A6A"
  },
  IlluminatedWordRead = {
    bg = "#efe1d7",
    fg = "#FDF8F3"
  },
  IlluminatedWordText = {
    bg = "#eedfd5",
    fg = "#FDF8F3"
  },
  IlluminatedWordWrite = {
    bg = "#eddbd0",
    fg = "#FDF8F3"
  },
  IncSearch = {
    bg = "#B08060",
    fg = "#1A1512"
  },
  IndentBlanklineChar = {
    fg = "#B0A8A0",
    nocombine = true
  },
  IndentBlanklineContextChar = {
    fg = "#6A7A8A",
    nocombine = true
  },
  IndentLine = {
    fg = "#B0A8A0",
    nocombine = true
  },
  IndentLineCurrent = {
    fg = "#6A7A8A",
    nocombine = true
  },
  Italic = {
    fg = "#2A2420",
    italic = true
  },
  Keyword = {
    fg = "#B02035",
    italic = true
  },
  LazyProgressDone = {
    bold = true,
    fg = "#A06070"
  },
  LazyProgressTodo = {
    bold = true,
    fg = "#B0A8A0"
  },
  LeapBackdrop = {
    fg = "#9A9590"
  },
  LeapLabel = {
    bold = true,
    fg = "#A06070"
  },
  LeapMatch = {
    bg = "#A06070",
    bold = true,
    fg = "#2A2420"
  },
  LineNr = {
    fg = "#B0A8A0"
  },
  LineNrAbove = {
    fg = "#B0A8A0"
  },
  LineNrBelow = {
    fg = "#B0A8A0"
  },
  LspCodeLens = {
    fg = "#9A9590"
  },
  LspFloatWinBorder = {
    fg = "#C04050"
  },
  LspFloatWinNormal = {
    bg = "#EAE3DC"
  },
  LspInfoBorder = {
    bg = "#EAE3DC",
    fg = "#C04050"
  },
  LspInlayHint = {
    bg = "#f1ece7",
    fg = "#B0A8A0"
  },
  LspKindArray = "@punctuation.bracket",
  LspKindBoolean = "@boolean",
  LspKindClass = "@type",
  LspKindColor = "Special",
  LspKindConstant = "@constant",
  LspKindConstructor = "@constructor",
  LspKindEnum = "@lsp.type.enum",
  LspKindEnumMember = "@lsp.type.enumMember",
  LspKindEvent = "Special",
  LspKindField = "@variable.member",
  LspKindFile = "Normal",
  LspKindFolder = "Directory",
  LspKindFunction = "@function",
  LspKindInterface = "@lsp.type.interface",
  LspKindKey = "@variable.member",
  LspKindKeyword = "@lsp.type.keyword",
  LspKindMethod = "@function.method",
  LspKindModule = "@module",
  LspKindNamespace = "@module",
  LspKindNull = "@constant.builtin",
  LspKindNumber = "@number",
  LspKindObject = "@constant",
  LspKindOperator = "@operator",
  LspKindPackage = "@module",
  LspKindProperty = "@property",
  LspKindReference = "@markup.link",
  LspKindSnippet = "Conceal",
  LspKindString = "@string",
  LspKindStruct = "@lsp.type.struct",
  LspKindText = "@markup",
  LspKindTypeParameter = "@lsp.type.typeParameter",
  LspKindUnit = "@lsp.type.struct",
  LspKindValue = "@string",
  LspKindVariable = "@variable",
  LspReferenceRead = {
    bg = "#efe1d7",
    fg = "#FDF8F3"
  },
  LspReferenceText = {
    bg = "#eedfd5",
    fg = "#FDF8F3"
  },
  LspReferenceWrite = {
    bg = "#eddbd0",
    fg = "#FDF8F3"
  },
  LspSagaBorderTitle = {
    fg = "#6A8A8A"
  },
  LspSagaCodeActionBorder = {
    fg = "#5A6A7A"
  },
  LspSagaCodeActionContent = {
    fg = "#7A5A6A"
  },
  LspSagaCodeActionTitle = {
    fg = "#6A7A8A"
  },
  LspSagaDefPreviewBorder = {
    fg = "#5A7A4A"
  },
  LspSagaFinderSelection = {
    fg = "#F0E0D8"
  },
  LspSagaHoverBorder = {
    fg = "#5A6A7A"
  },
  LspSagaRenameBorder = {
    fg = "#5A7A4A"
  },
  LspSagaSignatureHelpBorder = {
    fg = "#B02035"
  },
  LspSignatureActiveParameter = {
    bg = "#eedfd5",
    bold = true,
    fg = "#FDF8F3"
  },
  MatchParen = {
    bold = true,
    fg = "#B08060"
  },
  MiniAnimateCursor = {
    nocombine = true,
    reverse = true
  },
  MiniAnimateNormalFloat = "NormalFloat",
  MiniClueBorder = "FloatBorder",
  MiniClueDescGroup = "DiagnosticFloatingWarn",
  MiniClueDescSingle = "NormalFloat",
  MiniClueNextKey = "DiagnosticFloatingHint",
  MiniClueNextKeyWithPostkeys = "DiagnosticFloatingError",
  MiniClueSeparator = "DiagnosticFloatingInfo",
  MiniClueTitle = "FloatTitle",
  MiniCompletionActiveParameter = {
    underline = true
  },
  MiniCursorword = {
    bg = "#eedfd5",
    fg = "#FDF8F3"
  },
  MiniCursorwordCurrent = {
    bg = "#eddbd0",
    fg = "#FDF8F3"
  },
  MiniDepsChangeAdded = "diffAdded",
  MiniDepsChangeRemoved = "diffRemoved",
  MiniDepsHint = "DiagnosticHint",
  MiniDepsInfo = "DiagnosticInfo",
  MiniDepsMsgBreaking = "DiagnosticWarn",
  MiniDepsPlaceholder = "Comment",
  MiniDepsTitle = "Title",
  MiniDepsTitleError = {
    bg = "#B02035",
    fg = "#1A1512"
  },
  MiniDepsTitleSame = "Comment",
  MiniDepsTitleUpdate = {
    bg = "#5A7A4A",
    fg = "#1A1512"
  },
  MiniDiffOverAdd = "DiffAdd",
  MiniDiffOverChange = "DiffText",
  MiniDiffOverContext = "DiffChange",
  MiniDiffOverDelete = "DiffDelete",
  MiniDiffSignAdd = {
    fg = "#5A7A4A"
  },
  MiniDiffSignChange = {
    fg = "#7A6A8A"
  },
  MiniDiffSignDelete = {
    fg = "#B02035"
  },
  MiniFilesBorder = "FloatBorder",
  MiniFilesBorderModified = "DiagnosticFloatingWarn",
  MiniFilesCursorLine = "CursorLine",
  MiniFilesDirectory = "Directory",
  MiniFilesFile = {
    fg = "#2A2420"
  },
  MiniFilesNormal = "NormalFloat",
  MiniFilesTitle = "FloatTitle",
  MiniFilesTitleFocused = {
    bg = "#EAE3DC",
    bold = true,
    fg = "#C04050"
  },
  MiniHipatternsFixme = {
    bg = "#C03045",
    bold = true,
    fg = "#1A1512"
  },
  MiniHipatternsHack = {
    bg = "#C05030",
    bold = true,
    fg = "#1A1512"
  },
  MiniHipatternsNote = {
    bg = "#6A8A8A",
    bold = true,
    fg = "#1A1512"
  },
  MiniHipatternsTodo = {
    bg = "#8A9AAA",
    bold = true,
    fg = "#1A1512"
  },
  MiniIconsAzure = {
    fg = "#8A9AAA"
  },
  MiniIconsBlue = {
    fg = "#5A6A7A"
  },
  MiniIconsCyan = {
    fg = "#5A7A7A"
  },
  MiniIconsGreen = {
    fg = "#5A7A4A"
  },
  MiniIconsGrey = {
    fg = "#2A2420"
  },
  MiniIconsOrange = {
    fg = "#C05030"
  },
  MiniIconsPurple = {
    fg = "#7A5A6A"
  },
  MiniIconsRed = {
    fg = "#B02035"
  },
  MiniIconsYellow = {
    fg = "#B08060"
  },
  MiniIndentscopePrefix = {
    nocombine = true
  },
  MiniIndentscopeSymbol = {
    fg = "#6A7A8A",
    nocombine = true
  },
  MiniJump = {
    bg = "#A06070",
    fg = "#ffffff"
  },
  MiniJump2dDim = "Comment",
  MiniJump2dSpot = {
    bold = true,
    fg = "#A06070",
    nocombine = true
  },
  MiniJump2dSpotAhead = {
    bg = "#EAE3DC",
    fg = "#6A8A8A",
    nocombine = true
  },
  MiniJump2dSpotUnique = {
    bold = true,
    fg = "#C05030",
    nocombine = true
  },
  MiniMapNormal = "NormalFloat",
  MiniMapSymbolCount = "Special",
  MiniMapSymbolLine = "Title",
  MiniMapSymbolView = "Delimiter",
  MiniNotifyBorder = "FloatBorder",
  MiniNotifyNormal = "NormalFloat",
  MiniNotifyTitle = "FloatTitle",
  MiniOperatorsExchangeFrom = "IncSearch",
  MiniPickBorder = "FloatBorder",
  MiniPickBorderBusy = "DiagnosticFloatingWarn",
  MiniPickBorderText = {
    bg = "#EAE3DC",
    fg = "#6A8A8A"
  },
  MiniPickHeader = "DiagnosticFloatingHint",
  MiniPickIconDirectory = "Directory",
  MiniPickIconFile = "MiniPickNormal",
  MiniPickMatchCurrent = "CursorLine",
  MiniPickMatchMarked = "Visual",
  MiniPickMatchRanges = "DiagnosticFloatingHint",
  MiniPickNormal = "NormalFloat",
  MiniPickPreviewLine = "CursorLine",
  MiniPickPreviewRegion = "IncSearch",
  MiniPickPrompt = {
    bg = "#EAE3DC",
    fg = "#8A9AAA"
  },
  MiniStarterCurrent = {
    nocombine = true
  },
  MiniStarterFooter = {
    fg = "#B08060",
    italic = true
  },
  MiniStarterHeader = {
    fg = "#5A6A7A"
  },
  MiniStarterInactive = {
    fg = "#9A9590",
    italic = true
  },
  MiniStarterItem = {
    bg = "#F5F0EB",
    fg = "#2A2420"
  },
  MiniStarterItemBullet = {
    fg = "#C04050"
  },
  MiniStarterItemPrefix = {
    fg = "#C05030"
  },
  MiniStarterQuery = {
    fg = "#8A9AAA"
  },
  MiniStarterSection = {
    fg = "#6A7A8A"
  },
  MiniStatuslineDevinfo = {
    bg = "#B0A8A0",
    fg = "#6B5F58"
  },
  MiniStatuslineFileinfo = {
    bg = "#B0A8A0",
    fg = "#6B5F58"
  },
  MiniStatuslineFilename = {
    bg = "#E0D8D0",
    fg = "#6B5F58"
  },
  MiniStatuslineInactive = {
    bg = "#EAE3DC",
    fg = "#5A6A7A"
  },
  MiniStatuslineModeCommand = {
    bg = "#B08060",
    bold = true,
    fg = "#1A1512"
  },
  MiniStatuslineModeInsert = {
    bg = "#5A7A4A",
    bold = true,
    fg = "#1A1512"
  },
  MiniStatuslineModeNormal = {
    bg = "#5A6A7A",
    bold = true,
    fg = "#1A1512"
  },
  MiniStatuslineModeOther = {
    bg = "#5A7A7A",
    bold = true,
    fg = "#1A1512"
  },
  MiniStatuslineModeReplace = {
    bg = "#B02035",
    bold = true,
    fg = "#1A1512"
  },
  MiniStatuslineModeVisual = {
    bg = "#8A5A6A",
    bold = true,
    fg = "#1A1512"
  },
  MiniSurround = {
    bg = "#C05030",
    fg = "#1A1512"
  },
  MiniTablineCurrent = {
    bg = "#B0A8A0",
    fg = "#2A2420"
  },
  MiniTablineFill = {
    bg = "#1A1512"
  },
  MiniTablineHidden = {
    bg = "#EAE3DC",
    fg = "#9A9590"
  },
  MiniTablineModifiedCurrent = {
    bg = "#B0A8A0",
    fg = "#C05030"
  },
  MiniTablineModifiedHidden = {
    bg = "#EAE3DC",
    fg = "#d08068"
  },
  MiniTablineModifiedVisible = {
    bg = "#EAE3DC",
    fg = "#C05030"
  },
  MiniTablineTabpagesection = {
    bg = "#B0A8A0",
    fg = "NONE"
  },
  MiniTablineVisible = {
    bg = "#EAE3DC",
    fg = "#2A2420"
  },
  MiniTestEmphasis = {
    bold = true
  },
  MiniTestFail = {
    bold = true,
    fg = "#B02035"
  },
  MiniTestPass = {
    bold = true,
    fg = "#5A7A4A"
  },
  MiniTrailspace = {
    bg = "#B02035"
  },
  ModeMsg = {
    bold = true,
    fg = "#6B5F58"
  },
  MoreMsg = {
    fg = "#6A7A8A"
  },
  MsgArea = {
    fg = "#6B5F58"
  },
  NavicIconsArray = "LspKindArray",
  NavicIconsBoolean = "LspKindBoolean",
  NavicIconsClass = "LspKindClass",
  NavicIconsColor = "LspKindColor",
  NavicIconsConstant = "LspKindConstant",
  NavicIconsConstructor = "LspKindConstructor",
  NavicIconsEnum = "LspKindEnum",
  NavicIconsEnumMember = "LspKindEnumMember",
  NavicIconsEvent = "LspKindEvent",
  NavicIconsField = "LspKindField",
  NavicIconsFile = "LspKindFile",
  NavicIconsFolder = "LspKindFolder",
  NavicIconsFunction = "LspKindFunction",
  NavicIconsInterface = "LspKindInterface",
  NavicIconsKey = "LspKindKey",
  NavicIconsKeyword = "LspKindKeyword",
  NavicIconsMethod = "LspKindMethod",
  NavicIconsModule = "LspKindModule",
  NavicIconsNamespace = "LspKindNamespace",
  NavicIconsNull = "LspKindNull",
  NavicIconsNumber = "LspKindNumber",
  NavicIconsObject = "LspKindObject",
  NavicIconsOperator = "LspKindOperator",
  NavicIconsPackage = "LspKindPackage",
  NavicIconsProperty = "LspKindProperty",
  NavicIconsReference = "LspKindReference",
  NavicIconsSnippet = "LspKindSnippet",
  NavicIconsString = "LspKindString",
  NavicIconsStruct = "LspKindStruct",
  NavicIconsText = "LspKindText",
  NavicIconsTypeParameter = "LspKindTypeParameter",
  NavicIconsUnit = "LspKindUnit",
  NavicIconsValue = "LspKindValue",
  NavicIconsVariable = "LspKindVariable",
  NavicSeparator = {
    bg = "NONE",
    fg = "#2A2420"
  },
  NavicText = {
    bg = "NONE",
    fg = "#2A2420"
  },
  NeoTreeDimText = {
    fg = "#B0A8A0"
  },
  NeoTreeFileName = {
    fg = "#6B5F58"
  },
  NeoTreeGitModified = {
    fg = "#C05030"
  },
  NeoTreeGitStaged = {
    fg = "#6A8A5A"
  },
  NeoTreeGitUntracked = {
    fg = "#8A5A6A"
  },
  NeoTreeNormal = {
    bg = "#EAE3DC",
    fg = "#6B5F58"
  },
  NeoTreeNormalNC = {
    bg = "#EAE3DC",
    fg = "#6B5F58"
  },
  NeoTreeTabActive = {
    bg = "#EAE3DC",
    bold = true,
    fg = "#5A6A7A"
  },
  NeoTreeTabInactive = {
    bg = "#bbb6b0",
    fg = "#9A9590"
  },
  NeoTreeTabSeparatorActive = {
    bg = "#EAE3DC",
    fg = "#5A6A7A"
  },
  NeoTreeTabSeparatorInactive = {
    bg = "#bbb6b0",
    fg = "#F5F0EB"
  },
  NeogitBranch = {
    fg = "#8A5A6A"
  },
  NeogitDiffAddHighlight = {
    bg = "#ced3c3",
    fg = "#5A7A4A"
  },
  NeogitDiffContextHighlight = {
    bg = "#d3ccc6",
    fg = "#6B5F58"
  },
  NeogitDiffDeleteHighlight = {
    bg = "#dabbbb",
    fg = "#B02035"
  },
  NeogitHunkHeader = {
    bg = "#E0D8D0",
    fg = "#2A2420"
  },
  NeogitHunkHeaderHighlight = {
    bg = "#B0A8A0",
    fg = "#5A6A7A"
  },
  NeogitRemote = {
    fg = "#7A5A6A"
  },
  NeotestAdapterName = {
    bold = true,
    fg = "#7A5A6A"
  },
  NeotestBorder = {
    fg = "#5A6A7A"
  },
  NeotestDir = {
    fg = "#5A6A7A"
  },
  NeotestExpandMarker = {
    fg = "#6B5F58"
  },
  NeotestFailed = {
    fg = "#B02035"
  },
  NeotestFile = {
    fg = "#5A7A7A"
  },
  NeotestFocused = {
    fg = "#B08060"
  },
  NeotestIndent = {
    fg = "#6B5F58"
  },
  NeotestMarked = {
    fg = "#5A6A7A"
  },
  NeotestNamespace = {
    fg = "#6A8A8A"
  },
  NeotestPassed = {
    fg = "#5A7A4A"
  },
  NeotestRunning = {
    fg = "#B08060"
  },
  NeotestSkipped = {
    fg = "#5A6A7A"
  },
  NeotestTarget = {
    fg = "#5A6A7A"
  },
  NeotestTest = {
    fg = "#6B5F58"
  },
  NeotestWinSelect = {
    fg = "#5A6A7A"
  },
  NoiceCmdlineIconInput = {
    fg = "#B08060"
  },
  NoiceCmdlineIconLua = {
    fg = "#6A7A8A"
  },
  NoiceCmdlinePopupBorderInput = {
    fg = "#B08060"
  },
  NoiceCmdlinePopupBorderLua = {
    fg = "#6A7A8A"
  },
  NoiceCmdlinePopupTitleInput = {
    fg = "#B08060"
  },
  NoiceCmdlinePopupTitleLua = {
    fg = "#6A7A8A"
  },
  NoiceCompletionItemKindArray = "LspKindArray",
  NoiceCompletionItemKindBoolean = "LspKindBoolean",
  NoiceCompletionItemKindClass = "LspKindClass",
  NoiceCompletionItemKindColor = "LspKindColor",
  NoiceCompletionItemKindConstant = "LspKindConstant",
  NoiceCompletionItemKindConstructor = "LspKindConstructor",
  NoiceCompletionItemKindDefault = {
    bg = "NONE",
    fg = "#6B5F58"
  },
  NoiceCompletionItemKindEnum = "LspKindEnum",
  NoiceCompletionItemKindEnumMember = "LspKindEnumMember",
  NoiceCompletionItemKindEvent = "LspKindEvent",
  NoiceCompletionItemKindField = "LspKindField",
  NoiceCompletionItemKindFile = "LspKindFile",
  NoiceCompletionItemKindFolder = "LspKindFolder",
  NoiceCompletionItemKindFunction = "LspKindFunction",
  NoiceCompletionItemKindInterface = "LspKindInterface",
  NoiceCompletionItemKindKey = "LspKindKey",
  NoiceCompletionItemKindKeyword = "LspKindKeyword",
  NoiceCompletionItemKindMethod = "LspKindMethod",
  NoiceCompletionItemKindModule = "LspKindModule",
  NoiceCompletionItemKindNamespace = "LspKindNamespace",
  NoiceCompletionItemKindNull = "LspKindNull",
  NoiceCompletionItemKindNumber = "LspKindNumber",
  NoiceCompletionItemKindObject = "LspKindObject",
  NoiceCompletionItemKindOperator = "LspKindOperator",
  NoiceCompletionItemKindPackage = "LspKindPackage",
  NoiceCompletionItemKindProperty = "LspKindProperty",
  NoiceCompletionItemKindReference = "LspKindReference",
  NoiceCompletionItemKindSnippet = "LspKindSnippet",
  NoiceCompletionItemKindString = "LspKindString",
  NoiceCompletionItemKindStruct = "LspKindStruct",
  NoiceCompletionItemKindText = "LspKindText",
  NoiceCompletionItemKindTypeParameter = "LspKindTypeParameter",
  NoiceCompletionItemKindUnit = "LspKindUnit",
  NoiceCompletionItemKindValue = "LspKindValue",
  NoiceCompletionItemKindVariable = "LspKindVariable",
  NonText = {
    fg = "#B0A8A0"
  },
  Normal = {
    bg = "#F5F0EB",
    fg = "#2A2420"
  },
  NormalFloat = {
    bg = "#EAE3DC",
    fg = "#2A2420"
  },
  NormalNC = {
    bg = "#F5F0EB",
    fg = "#2A2420"
  },
  NormalSB = {
    bg = "#EAE3DC",
    fg = "#6B5F58"
  },
  NotifyBackground = {
    bg = "#F5F0EB",
    fg = "#2A2420"
  },
  NotifyDEBUGBody = {
    bg = "#F5F0EB",
    fg = "#2A2420"
  },
  NotifyDEBUGBorder = {
    bg = "#F5F0EB",
    fg = "#dad5d0"
  },
  NotifyDEBUGIcon = {
    fg = "#9A9590"
  },
  NotifyDEBUGTitle = {
    fg = "#9A9590"
  },
  NotifyERRORBody = {
    bg = "#F5F0EB",
    fg = "#2A2420"
  },
  NotifyERRORBorder = {
    bg = "#F5F0EB",
    fg = "#e5b6b9"
  },
  NotifyERRORIcon = {
    fg = "#C03045"
  },
  NotifyERRORTitle = {
    fg = "#C03045"
  },
  NotifyINFOBody = {
    bg = "#F5F0EB",
    fg = "#2A2420"
  },
  NotifyINFOBorder = {
    bg = "#F5F0EB",
    fg = "#d5d6d8"
  },
  NotifyINFOIcon = {
    fg = "#8A9AAA"
  },
  NotifyINFOTitle = {
    fg = "#8A9AAA"
  },
  NotifyTRACEBody = {
    bg = "#F5F0EB",
    fg = "#2A2420"
  },
  NotifyTRACEBorder = {
    bg = "#F5F0EB",
    fg = "#d0c3c4"
  },
  NotifyTRACEIcon = {
    fg = "#7A5A6A"
  },
  NotifyTRACETitle = {
    fg = "#7A5A6A"
  },
  NotifyWARNBody = {
    bg = "#F5F0EB",
    fg = "#2A2420"
  },
  NotifyWARNBorder = {
    bg = "#F5F0EB",
    fg = "#e5c0b3"
  },
  NotifyWARNIcon = {
    fg = "#C05030"
  },
  NotifyWARNTitle = {
    fg = "#C05030"
  },
  NvimTreeFolderIcon = {
    bg = "NONE",
    fg = "#5A6A7A"
  },
  NvimTreeGitDeleted = {
    fg = "#B02035"
  },
  NvimTreeGitDirty = {
    fg = "#7A6A8A"
  },
  NvimTreeGitNew = {
    fg = "#5A7A4A"
  },
  NvimTreeImageFile = {
    fg = "#6B5F58"
  },
  NvimTreeIndentMarker = {
    fg = "#B0A8A0"
  },
  NvimTreeNormal = {
    bg = "#EAE3DC",
    fg = "#6B5F58"
  },
  NvimTreeNormalNC = {
    bg = "#EAE3DC",
    fg = "#6B5F58"
  },
  NvimTreeOpenedFile = {
    bg = "#E0D8D0"
  },
  NvimTreeRootFolder = {
    bold = true,
    fg = "#5A6A7A"
  },
  NvimTreeSpecialFile = {
    fg = "#7A5A6A",
    underline = true
  },
  NvimTreeSymlink = {
    fg = "#5A6A7A"
  },
  NvimTreeWinSeparator = {
    bg = "#EAE3DC",
    fg = "#EAE3DC"
  },
  OctoDetailsLabel = {
    bold = true,
    fg = "#6A7A8A"
  },
  OctoDetailsValue = "@variable.member",
  OctoDirty = {
    bold = true,
    fg = "#C05030"
  },
  OctoIssueTitle = {
    bold = true,
    fg = "#7A5A6A"
  },
  OctoStateChangesRequested = "DiagnosticVirtualTextWarn",
  OctoStateClosed = "DiagnosticVirtualTextError",
  OctoStateMerged = {
    bg = "#eae1de",
    fg = "#8A5A6A"
  },
  OctoStateOpen = "DiagnosticVirtualTextHint",
  OctoStatePending = "DiagnosticVirtualTextWarn",
  OctoStatusColumn = {
    fg = "#6A7A8A"
  },
  Operator = {
    fg = "#4A5A6A"
  },
  Pmenu = {
    bg = "#EAE3DC",
    fg = "#2A2420"
  },
  PmenuMatch = {
    bg = "#EAE3DC",
    fg = "#8A9AAA"
  },
  PmenuMatchSel = {
    bg = "#eddbd0",
    fg = "#FDF8F3"
  },
  PmenuSbar = {
    bg = "#e0d9d3"
  },
  PmenuSel = {
    bg = "#eddbd0",
    fg = "#FDF8F3"
  },
  PmenuThumb = {
    bg = "#B0A8A0"
  },
  PreProc = {
    fg = "#6A8A8A"
  },
  Question = {
    fg = "#8A9AAA"
  },
  QuickFixLine = {
    bg = "#F0E0D8",
    bold = true
  },
  RainbowDelimiterBlue = {
    fg = "#5A6A7A"
  },
  RainbowDelimiterCyan = {
    fg = "#6A8A8A"
  },
  RainbowDelimiterGreen = {
    fg = "#5A7A4A"
  },
  RainbowDelimiterOrange = {
    fg = "#C05030"
  },
  RainbowDelimiterRed = {
    fg = "#B02035"
  },
  RainbowDelimiterViolet = {
    fg = "#7A5A6A"
  },
  RainbowDelimiterYellow = {
    fg = "#B08060"
  },
  ReferencesCount = {
    fg = "#7A5A6A"
  },
  ReferencesIcon = {
    fg = "#5A6A7A"
  },
  RenderMarkdownBullet = {
    fg = "#C05030"
  },
  RenderMarkdownCode = {
    bg = "#EAE3DC"
  },
  RenderMarkdownCodeInline = "@markup.raw.markdown_inline",
  RenderMarkdownDash = {
    fg = "#C05030"
  },
  RenderMarkdownH1Bg = {
    bg = "#eedbd9"
  },
  RenderMarkdownH1Fg = {
    bold = true,
    fg = "#B02035"
  },
  RenderMarkdownH2Bg = {
    bg = "#f0e0d8"
  },
  RenderMarkdownH2Fg = {
    bold = true,
    fg = "#C05030"
  },
  RenderMarkdownH3Bg = {
    bg = "#eee5dd"
  },
  RenderMarkdownH3Fg = {
    bold = true,
    fg = "#B08060"
  },
  RenderMarkdownH4Bg = {
    bg = "#e6e4db"
  },
  RenderMarkdownH4Fg = {
    bold = true,
    fg = "#5A7A4A"
  },
  RenderMarkdownH5Bg = {
    bg = "#e6e4e0"
  },
  RenderMarkdownH5Fg = {
    bold = true,
    fg = "#5A7A7A"
  },
  RenderMarkdownH6Bg = {
    bg = "#e7e6e1"
  },
  RenderMarkdownH6Fg = {
    bold = true,
    fg = "#6A8A8A"
  },
  RenderMarkdownH7Bg = {
    bg = "#e7e4e1"
  },
  RenderMarkdownH7Fg = {
    bold = true,
    fg = "#6A7A8A"
  },
  RenderMarkdownH8Bg = {
    bg = "#e9e1de"
  },
  RenderMarkdownH8Fg = {
    bold = true,
    fg = "#7A5A6A"
  },
  RenderMarkdownTableHead = {
    fg = "#B02035"
  },
  RenderMarkdownTableRow = {
    fg = "#C05030"
  },
  ScrollbarError = {
    bg = "NONE",
    fg = "#C03045"
  },
  ScrollbarErrorHandle = {
    bg = "#E0D8D0",
    fg = "#C03045"
  },
  ScrollbarHandle = {
    bg = "#E0D8D0",
    fg = "NONE"
  },
  ScrollbarHint = {
    bg = "NONE",
    fg = "#6A8A8A"
  },
  ScrollbarHintHandle = {
    bg = "#E0D8D0",
    fg = "#6A8A8A"
  },
  ScrollbarInfo = {
    bg = "NONE",
    fg = "#8A9AAA"
  },
  ScrollbarInfoHandle = {
    bg = "#E0D8D0",
    fg = "#8A9AAA"
  },
  ScrollbarMisc = {
    bg = "NONE",
    fg = "#7A5A6A"
  },
  ScrollbarMiscHandle = {
    bg = "#E0D8D0",
    fg = "#7A5A6A"
  },
  ScrollbarSearch = {
    bg = "NONE",
    fg = "#C05030"
  },
  ScrollbarSearchHandle = {
    bg = "#E0D8D0",
    fg = "#C05030"
  },
  ScrollbarWarn = {
    bg = "NONE",
    fg = "#C05030"
  },
  ScrollbarWarnHandle = {
    bg = "#E0D8D0",
    fg = "#C05030"
  },
  Search = {
    bg = "#F5D5D0",
    fg = "#2A2420"
  },
  SidekickDiffAdd = "DiffAdd",
  SidekickDiffContext = "DiffChange",
  SidekickDiffDelete = "DiffDelete",
  SidekickSignAdd = {
    fg = "#5A7A4A"
  },
  SidekickSignChange = {
    fg = "#7A6A8A"
  },
  SidekickSignDelete = {
    fg = "#B02035"
  },
  SignColumn = {
    bg = "#F5F0EB",
    fg = "#B0A8A0"
  },
  SignColumnSB = {
    bg = "#EAE3DC",
    fg = "#B0A8A0"
  },
  SnacksDashboardDesc = {
    fg = "#6A8A8A"
  },
  SnacksDashboardDir = {
    fg = "#B0A8A0"
  },
  SnacksDashboardFooter = {
    fg = "#6A7A8A"
  },
  SnacksDashboardHeader = {
    fg = "#5A6A7A"
  },
  SnacksDashboardIcon = {
    fg = "#6A7A8A"
  },
  SnacksDashboardKey = {
    fg = "#C05030"
  },
  SnacksDashboardSpecial = {
    fg = "#7A5A6A"
  },
  SnacksDiffLabel = {
    bold = true,
    fg = "#6A7A8A"
  },
  SnacksFooterDesc = "SnacksProfilerBadgeInfo",
  SnacksFooterKey = "SnacksProfilerIconInfo",
  SnacksGhDiffHeader = {
    bg = "#e7e4e1",
    fg = "#6A7A8A"
  },
  SnacksGhLabel = {
    bold = true,
    fg = "#6A7A8A"
  },
  SnacksIndent = {
    fg = "#B0A8A0",
    nocombine = true
  },
  SnacksIndent1 = {
    fg = "#B02035",
    nocombine = true
  },
  SnacksIndent2 = {
    fg = "#C05030",
    nocombine = true
  },
  SnacksIndent3 = {
    fg = "#B08060",
    nocombine = true
  },
  SnacksIndent4 = {
    fg = "#5A7A4A",
    nocombine = true
  },
  SnacksIndent5 = {
    fg = "#5A7A7A",
    nocombine = true
  },
  SnacksIndent6 = {
    fg = "#6A8A8A",
    nocombine = true
  },
  SnacksIndent7 = {
    fg = "#6A7A8A",
    nocombine = true
  },
  SnacksIndent8 = {
    fg = "#7A5A6A",
    nocombine = true
  },
  SnacksIndentScope = {
    fg = "#6A7A8A",
    nocombine = true
  },
  SnacksInputBorder = {
    fg = "#B08060"
  },
  SnacksInputIcon = {
    fg = "#6A7A8A"
  },
  SnacksInputTitle = {
    fg = "#B08060"
  },
  SnacksNotifierBorderDebug = {
    bg = "#F5F0EB",
    fg = "#d1ccc7"
  },
  SnacksNotifierBorderError = {
    bg = "#F5F0EB",
    fg = "#e0a3a9"
  },
  SnacksNotifierBorderInfo = {
    bg = "#F5F0EB",
    fg = "#caced1"
  },
  SnacksNotifierBorderTrace = {
    bg = "#F5F0EB",
    fg = "#c4b4b7"
  },
  SnacksNotifierBorderWarn = {
    bg = "#F5F0EB",
    fg = "#e0b0a0"
  },
  SnacksNotifierDebug = {
    bg = "#F5F0EB",
    fg = "#2A2420"
  },
  SnacksNotifierError = {
    bg = "#F5F0EB",
    fg = "#2A2420"
  },
  SnacksNotifierIconDebug = {
    fg = "#9A9590"
  },
  SnacksNotifierIconError = {
    fg = "#C03045"
  },
  SnacksNotifierIconInfo = {
    fg = "#8A9AAA"
  },
  SnacksNotifierIconTrace = {
    fg = "#7A5A6A"
  },
  SnacksNotifierIconWarn = {
    fg = "#C05030"
  },
  SnacksNotifierInfo = {
    bg = "#F5F0EB",
    fg = "#2A2420"
  },
  SnacksNotifierTitleDebug = {
    fg = "#9A9590"
  },
  SnacksNotifierTitleError = {
    fg = "#C03045"
  },
  SnacksNotifierTitleInfo = {
    fg = "#8A9AAA"
  },
  SnacksNotifierTitleTrace = {
    fg = "#7A5A6A"
  },
  SnacksNotifierTitleWarn = {
    fg = "#C05030"
  },
  SnacksNotifierTrace = {
    bg = "#F5F0EB",
    fg = "#2A2420"
  },
  SnacksNotifierWarn = {
    bg = "#F5F0EB",
    fg = "#2A2420"
  },
  SnacksPickerBoxTitle = {
    bg = "#EAE3DC",
    fg = "#C05030"
  },
  SnacksPickerInputBorder = {
    bg = "#EAE3DC",
    fg = "#C05030"
  },
  SnacksPickerInputTitle = {
    bg = "#EAE3DC",
    fg = "#C05030"
  },
  SnacksPickerPickWin = {
    bg = "#F5D5D0",
    bold = true,
    fg = "#2A2420"
  },
  SnacksPickerPickWinCurrent = {
    bg = "#A06070",
    bold = true,
    fg = "#2A2420"
  },
  SnacksPickerSelected = {
    fg = "#A06070"
  },
  SnacksPickerToggle = "SnacksProfilerBadgeInfo",
  SnacksProfilerBadgeInfo = {
    bg = "#e7e4e1",
    fg = "#6A7A8A"
  },
  SnacksProfilerBadgeTrace = {
    bg = "#f1ece7",
    fg = "#B0A8A0"
  },
  SnacksProfilerIconInfo = {
    bg = "#cbcdce",
    fg = "#6A7A8A"
  },
  SnacksProfilerIconTrace = {
    bg = "#eae4de",
    fg = "#B0A8A0"
  },
  SnacksZenIcon = {
    fg = "#7A5A6A"
  },
  Sneak = {
    bg = "#8A5A6A",
    fg = "#E0D8D0"
  },
  SneakScope = {
    bg = "#F0E0D8"
  },
  Special = {
    fg = "#8A9AAA"
  },
  SpecialKey = {
    fg = "#B0A8A0"
  },
  SpellBad = {
    sp = "#C03045",
    undercurl = true
  },
  SpellCap = {
    sp = "#C05030",
    undercurl = true
  },
  SpellLocal = {
    sp = "#8A9AAA",
    undercurl = true
  },
  SpellRare = {
    sp = "#6A8A8A",
    undercurl = true
  },
  Statement = {
    fg = "#7A5A6A"
  },
  StatusLine = {
    bg = "#EAE3DC",
    fg = "#6B5F58"
  },
  StatusLineNC = {
    bg = "#EAE3DC",
    fg = "#B0A8A0"
  },
  String = {
    fg = "#5A7A4A"
  },
  Substitute = {
    bg = "#B02035",
    fg = "#1A1512"
  },
  SupermavenSuggestion = {
    fg = "#A0A8B0"
  },
  TabLine = {
    bg = "#EAE3DC",
    fg = "#B0A8A0"
  },
  TabLineFill = {
    bg = "#1A1512"
  },
  TabLineSel = {
    bg = "#8A9AAA",
    fg = "#1A1512"
  },
  TargetWord = {
    fg = "#6A8A8A"
  },
  TelescopeBorder = {
    bg = "#EAE3DC",
    fg = "#C04050"
  },
  TelescopeNormal = {
    bg = "#EAE3DC",
    fg = "#2A2420"
  },
  TelescopePromptBorder = {
    bg = "#EAE3DC",
    fg = "#C05030"
  },
  TelescopePromptTitle = {
    bg = "#EAE3DC",
    fg = "#C05030"
  },
  TelescopeResultsComment = {
    fg = "#9A9590"
  },
  Title = {
    bold = true,
    fg = "#8A9AAA"
  },
  Todo = {
    bg = "#B08060",
    fg = "#F5F0EB"
  },
  TreesitterContext = {
    bg = "#beb6af"
  },
  TroubleCount = {
    bg = "#B0A8A0",
    fg = "#8A5A6A"
  },
  TroubleNormal = {
    bg = "#EAE3DC",
    fg = "#2A2420"
  },
  TroubleText = {
    fg = "#6B5F58"
  },
  Type = {
    fg = "#8A9AAA"
  },
  Underlined = {
    underline = true
  },
  VertSplit = {
    fg = "#D5CEC7"
  },
  VimwikiHR = {
    bg = "NONE",
    fg = "#B08060"
  },
  VimwikiHeader1 = {
    bg = "NONE",
    bold = true,
    fg = "#B02035"
  },
  VimwikiHeader2 = {
    bg = "NONE",
    bold = true,
    fg = "#C05030"
  },
  VimwikiHeader3 = {
    bg = "NONE",
    bold = true,
    fg = "#B08060"
  },
  VimwikiHeader4 = {
    bg = "NONE",
    bold = true,
    fg = "#5A7A4A"
  },
  VimwikiHeader5 = {
    bg = "NONE",
    bold = true,
    fg = "#5A7A7A"
  },
  VimwikiHeader6 = {
    bg = "NONE",
    bold = true,
    fg = "#6A8A8A"
  },
  VimwikiHeader7 = {
    bg = "NONE",
    bold = true,
    fg = "#6A7A8A"
  },
  VimwikiHeader8 = {
    bg = "NONE",
    bold = true,
    fg = "#7A5A6A"
  },
  VimwikiHeaderChar = {
    bg = "NONE",
    fg = "#B08060"
  },
  VimwikiLink = {
    bg = "NONE",
    fg = "#5A6A7A"
  },
  VimwikiList = {
    bg = "NONE",
    fg = "#C05030"
  },
  VimwikiMarkers = {
    bg = "NONE",
    fg = "#5A6A7A"
  },
  VimwikiTag = {
    bg = "NONE",
    fg = "#5A7A4A"
  },
  Visual = {
    bg = "#F0E0D8",
    fg = "#FDF8F3"
  },
  VisualNOS = {
    bg = "#F0E0D8",
    fg = "#FDF8F3"
  },
  WarningMsg = {
    fg = "#C05030"
  },
  WhichKey = {
    fg = "#6A8A8A"
  },
  WhichKeyDesc = {
    fg = "#8A5A6A"
  },
  WhichKeyGroup = {
    fg = "#5A6A7A"
  },
  WhichKeyNormal = {
    bg = "#EAE3DC"
  },
  WhichKeySeparator = {
    fg = "#9A9590"
  },
  WhichKeyValue = {
    fg = "#6B5F58"
  },
  Whitespace = {
    fg = "#B0A8A0"
  },
  WildMenu = {
    bg = "#F0E0D8"
  },
  WinBar = "StatusLine",
  WinBarNC = "StatusLineNC",
  WinSeparator = {
    bold = true,
    fg = "#D5CEC7"
  },
  YankyPut = "Search",
  YankyYanked = "IncSearch",
  debugBreakpoint = {
    bg = "#eae7e5",
    fg = "#8A9AAA"
  },
  debugPC = {
    bg = "#EAE3DC"
  },
  diffAdded = {
    bg = "#ced3c3",
    fg = "#5A7A4A"
  },
  diffChanged = {
    bg = "#efeae5",
    fg = "#7A6A8A"
  },
  diffFile = {
    fg = "#8A9AAA"
  },
  diffIndexLine = {
    fg = "#8A5A6A"
  },
  diffLine = {
    fg = "#9A9590"
  },
  diffNewFile = {
    bg = "#ced3c3",
    fg = "#8A9AAA"
  },
  diffOldFile = {
    bg = "#dabbbb",
    fg = "#8A9AAA"
  },
  diffRemoved = {
    bg = "#dabbbb",
    fg = "#B02035"
  },
  dosIniLabel = "@property",
  healthError = {
    fg = "#C03045"
  },
  healthSuccess = {
    fg = "#6A8A5A"
  },
  healthWarning = {
    fg = "#C05030"
  },
  helpCommand = {
    bg = "#A0A8B0",
    fg = "#8A9AAA"
  },
  helpExample = {
    fg = "#9A9590"
  },
  htmlH1 = {
    bold = true,
    fg = "#A06070"
  },
  htmlH2 = {
    bold = true,
    fg = "#8A9AAA"
  },
  illuminatedCurWord = {
    bg = "#eedfd5",
    fg = "#FDF8F3"
  },
  illuminatedWord = {
    bg = "#eedfd5",
    fg = "#FDF8F3"
  },
  lCursor = {
    bg = "#2A2420",
    fg = "#F5F0EB"
  },
  qfFileName = {
    fg = "#8A9AAA"
  },
  qfLineNr = {
    fg = "#6B5F58"
  }
}
