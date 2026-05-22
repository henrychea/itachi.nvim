local colors = {
  _name = "itachi_dark",
  _repo_url = "https://github.com/monkedevlife/itachi.nvim",
  _style = "dark",
  bg = "#0A0B0F",
  bg_dark = "#07080B",
  bg_dark1 = "#07080B",
  bg_float = "#07080B",
  bg_highlight = "#171A22",
  bg_popup = "#07080B",
  bg_search = "#4a4e59",
  bg_sidebar = "#07080B",
  bg_statusline = "#07080B",
  bg_visual = "#2B1A15",
  black = "#050608",
  blue = "#6B5654",
  blue0 = "#7D2430",
  blue1 = "#8B5B54",
  blue2 = "#B07A68",
  blue5 = "#664A46",
  blue6 = "#E9B38B",
  blue7 = "#261A1A",
  border = "#22252E",
  border_highlight = "#7D2430",
  comment = "#6B6672",
  cyan = "#A78472",
  dark3 = "#5A5F6B",
  dark5 = "#6B6672",
  delta = {
    add = "#3d3431",
    delete = "#671e2b"
  },
  diff = {
    add = "#262222",
    change = "#0e0d11",
    delete = "#2b0f16",
    text = "#261A1A"
  },
  error = "#D9364E",
  fg = "#D9D2CB",
  fg_dark = "#ACA09A",
  fg_float = "#D9D2CB",
  fg_gutter = "#5A5F6B",
  fg_sidebar = "#ACA09A",
  fg_visual = "#ACA09A",
  git = {
    add = "#7B655A",
    change = "#8B6475",
    delete = "#C1263D",
    ignore = "#5A5F6B"
  },
  green = "#7B655A",
  green1 = "#9A7B67",
  green2 = "#A78472",
  hint = "#A78472",
  info = "#B07A68",
  magenta = "#82514B",
  magenta2 = "#B5604F",
  none = "NONE",
  orange = "#C85A3B",
  orange1 = "#E9B38B",
  purple = "#724640",
  rainbow = { "#C1263D", "#C85A3B", "#C08A62", "#7B655A", "#7B6157", "#A78472", "#8B5B54", "#724640" },
  red = "#C1263D",
  red1 = "#D9364E",
  red2 = "#8E1B2C",
  teal = "#7B6157",
  terminal = {
    black = "#050608",
    black_bright = "#414652",
    blue = "#6B5654",
    blue_bright = "#d3cccc",
    cyan = "#A78472",
    cyan_bright = "#e5dad5",
    green = "#7B655A",
    green_bright = "#d7d1ce",
    magenta = "#82514B",
    magenta_bright = "#dacbc9",
    red = "#C1263D",
    red_bright = "#ecbec5",
    white = "#ACA09A",
    white_bright = "#D9D2CB",
    yellow = "#C08A62",
    yellow_bright = "#ecdcd0"
  },
  terminal_black = "#414652",
  todo = "#6B5654",
  warning = "#C85A3B",
  white = "#F3E8E2",
  yellow = "#C08A62"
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
    fg = "#D9364E"
  },
  ["@comment.hint"] = {
    fg = "#A78472"
  },
  ["@comment.info"] = {
    fg = "#B07A68"
  },
  ["@comment.note"] = {
    fg = "#A78472"
  },
  ["@comment.todo"] = {
    fg = "#6B5654"
  },
  ["@comment.warning"] = {
    fg = "#C85A3B"
  },
  ["@constant"] = "Constant",
  ["@constant.builtin"] = "Special",
  ["@constant.macro"] = "Define",
  ["@constructor"] = {
    fg = "#B5604F"
  },
  ["@constructor.tsx"] = {
    fg = "#B07A68"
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
    fg = "#C1263D",
    italic = true
  },
  ["@keyword.conditional"] = "Conditional",
  ["@keyword.coroutine"] = "@keyword",
  ["@keyword.debug"] = "Debug",
  ["@keyword.directive"] = "PreProc",
  ["@keyword.directive.define"] = "Define",
  ["@keyword.exception"] = "Exception",
  ["@keyword.function"] = {
    fg = "#8E1B2C"
  },
  ["@keyword.import"] = "Include",
  ["@keyword.operator"] = "@operator",
  ["@keyword.repeat"] = "Repeat",
  ["@keyword.return"] = "@keyword",
  ["@keyword.storage"] = "StorageClass",
  ["@label"] = {
    fg = "#B07A68"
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
    fg = "#a27f78"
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
    sp = "#D9364E",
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
    fg = "#714b46"
  },
  ["@lsp.typemod.typeAlias.defaultLibrary"] = {
    fg = "#714b46"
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
    bg = "#1c0e14",
    bold = true,
    fg = "#C1263D"
  },
  ["@markup.heading.2.markdown"] = {
    bg = "#1d1313",
    bold = true,
    fg = "#C85A3B"
  },
  ["@markup.heading.3.markdown"] = {
    bg = "#1c1817",
    bold = true,
    fg = "#C08A62"
  },
  ["@markup.heading.4.markdown"] = {
    bg = "#151417",
    bold = true,
    fg = "#7B655A"
  },
  ["@markup.heading.5.markdown"] = {
    bg = "#151416",
    bold = true,
    fg = "#7B6157"
  },
  ["@markup.heading.6.markdown"] = {
    bg = "#1a1719",
    bold = true,
    fg = "#A78472"
  },
  ["@markup.heading.7.markdown"] = {
    bg = "#171316",
    bold = true,
    fg = "#8B5B54"
  },
  ["@markup.heading.8.markdown"] = {
    bg = "#141114",
    bold = true,
    fg = "#724640"
  },
  ["@markup.italic"] = {
    italic = true
  },
  ["@markup.link"] = {
    fg = "#7B6157"
  },
  ["@markup.link.label"] = "SpecialChar",
  ["@markup.link.label.symbol"] = "Identifier",
  ["@markup.link.url"] = "Underlined",
  ["@markup.list"] = {
    fg = "#664A46"
  },
  ["@markup.list.checked"] = {
    fg = "#9A7B67"
  },
  ["@markup.list.markdown"] = {
    bold = true,
    fg = "#C85A3B"
  },
  ["@markup.list.unchecked"] = {
    fg = "#B07A68"
  },
  ["@markup.math"] = "Special",
  ["@markup.raw"] = "String",
  ["@markup.raw.markdown_inline"] = {
    bg = "#414652",
    fg = "#8B5B54"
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
    fg = "#C1263D"
  },
  ["@namespace.builtin"] = "@variable.builtin",
  ["@none"] = {},
  ["@number"] = "Number",
  ["@number.float"] = "Float",
  ["@operator"] = {
    fg = "#664A46"
  },
  ["@property"] = {
    fg = "#A78472"
  },
  ["@punctuation.bracket"] = {
    fg = "#ACA09A"
  },
  ["@punctuation.delimiter"] = {
    fg = "#664A46"
  },
  ["@punctuation.special"] = {
    fg = "#664A46"
  },
  ["@punctuation.special.markdown"] = {
    fg = "#C85A3B"
  },
  ["@string"] = "String",
  ["@string.documentation"] = {
    fg = "#C08A62"
  },
  ["@string.escape"] = {
    fg = "#B5604F"
  },
  ["@string.regexp"] = {
    fg = "#B07A68"
  },
  ["@tag"] = "Label",
  ["@tag.attribute"] = "@property",
  ["@tag.delimiter"] = "Delimiter",
  ["@tag.delimiter.tsx"] = {
    fg = "#64433f"
  },
  ["@tag.javascript"] = {
    fg = "#C1263D"
  },
  ["@tag.tsx"] = {
    fg = "#C1263D"
  },
  ["@type"] = "Type",
  ["@type.builtin"] = {
    fg = "#926658"
  },
  ["@type.definition"] = "Typedef",
  ["@type.qualifier"] = "@keyword",
  ["@variable"] = {
    fg = "#D9D2CB"
  },
  ["@variable.builtin"] = {
    fg = "#8E1B2C"
  },
  ["@variable.member"] = {
    fg = "#A78472"
  },
  ["@variable.parameter"] = {
    fg = "#C85A3B"
  },
  ["@variable.parameter.builtin"] = {
    fg = "#cf7156"
  },
  ALEErrorSign = {
    fg = "#D9364E"
  },
  ALEWarningSign = {
    fg = "#C85A3B"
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
    fg = "#5A5F6B"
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
    fg = "#D9D2CB"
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
    fg = "#A78472"
  },
  AlphaFooter = {
    fg = "#8B5B54"
  },
  AlphaHeader = {
    fg = "#6B5654"
  },
  AlphaHeaderLabel = {
    fg = "#C85A3B"
  },
  AlphaShortcut = {
    fg = "#C85A3B"
  },
  BlinkCmpDoc = {
    bg = "#07080B",
    fg = "#D9D2CB"
  },
  BlinkCmpDocBorder = {
    bg = "#07080B",
    fg = "#7D2430"
  },
  BlinkCmpGhostText = {
    fg = "#414652"
  },
  BlinkCmpKindArray = "LspKindArray",
  BlinkCmpKindBoolean = "LspKindBoolean",
  BlinkCmpKindClass = "LspKindClass",
  BlinkCmpKindCodeium = {
    bg = "NONE",
    fg = "#7B6157"
  },
  BlinkCmpKindColor = "LspKindColor",
  BlinkCmpKindConstant = "LspKindConstant",
  BlinkCmpKindConstructor = "LspKindConstructor",
  BlinkCmpKindCopilot = {
    bg = "NONE",
    fg = "#7B6157"
  },
  BlinkCmpKindDefault = {
    bg = "NONE",
    fg = "#ACA09A"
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
    fg = "#7B6157"
  },
  BlinkCmpKindTabNine = {
    bg = "NONE",
    fg = "#7B6157"
  },
  BlinkCmpKindText = "LspKindText",
  BlinkCmpKindTypeParameter = "LspKindTypeParameter",
  BlinkCmpKindUnit = "LspKindUnit",
  BlinkCmpKindValue = "LspKindValue",
  BlinkCmpKindVariable = "LspKindVariable",
  BlinkCmpLabel = {
    bg = "NONE",
    fg = "#D9D2CB"
  },
  BlinkCmpLabelDeprecated = {
    bg = "NONE",
    fg = "#5A5F6B",
    strikethrough = true
  },
  BlinkCmpLabelMatch = {
    bg = "NONE",
    fg = "#8B5B54"
  },
  BlinkCmpMenu = {
    bg = "#07080B",
    fg = "#D9D2CB"
  },
  BlinkCmpMenuBorder = {
    bg = "#07080B",
    fg = "#7D2430"
  },
  BlinkCmpSignatureHelp = {
    bg = "#07080B",
    fg = "#D9D2CB"
  },
  BlinkCmpSignatureHelpBorder = {
    bg = "#07080B",
    fg = "#7D2430"
  },
  Bold = {
    bold = true,
    fg = "#D9D2CB"
  },
  BufferAlternate = {
    bg = "#5A5F6B",
    fg = "#D9D2CB"
  },
  BufferAlternateADDED = {
    bg = "#5A5F6B",
    fg = "#7B655A"
  },
  BufferAlternateCHANGED = {
    bg = "#5A5F6B",
    fg = "#8B6475"
  },
  BufferAlternateDELETED = {
    bg = "#5A5F6B",
    fg = "#C1263D"
  },
  BufferAlternateERROR = {
    bg = "#5A5F6B",
    fg = "#D9364E"
  },
  BufferAlternateHINT = {
    bg = "#5A5F6B",
    fg = "#A78472"
  },
  BufferAlternateINFO = {
    bg = "#5A5F6B",
    fg = "#B07A68"
  },
  BufferAlternateIndex = {
    bg = "#5A5F6B",
    fg = "#B07A68"
  },
  BufferAlternateMod = {
    bg = "#5A5F6B",
    fg = "#C85A3B"
  },
  BufferAlternateSign = {
    bg = "#5A5F6B",
    fg = "#B07A68"
  },
  BufferAlternateTarget = {
    bg = "#5A5F6B",
    fg = "#C1263D"
  },
  BufferAlternateWARN = {
    bg = "#5A5F6B",
    fg = "#C85A3B"
  },
  BufferCurrent = {
    bg = "#0A0B0F",
    fg = "#D9D2CB"
  },
  BufferCurrentADDED = {
    bg = "#0A0B0F",
    fg = "#7B655A"
  },
  BufferCurrentCHANGED = {
    bg = "#0A0B0F",
    fg = "#8B6475"
  },
  BufferCurrentDELETED = {
    bg = "#0A0B0F",
    fg = "#C1263D"
  },
  BufferCurrentERROR = {
    bg = "#0A0B0F",
    fg = "#D9364E"
  },
  BufferCurrentHINT = {
    bg = "#0A0B0F",
    fg = "#A78472"
  },
  BufferCurrentINFO = {
    bg = "#0A0B0F",
    fg = "#B07A68"
  },
  BufferCurrentIndex = {
    bg = "#0A0B0F",
    fg = "#B07A68"
  },
  BufferCurrentMod = {
    bg = "#0A0B0F",
    fg = "#C85A3B"
  },
  BufferCurrentSign = {
    bg = "#0A0B0F",
    fg = "#0A0B0F"
  },
  BufferCurrentTarget = {
    bg = "#0A0B0F",
    fg = "#C1263D"
  },
  BufferCurrentWARN = {
    bg = "#0A0B0F",
    fg = "#C85A3B"
  },
  BufferInactive = {
    bg = "#0f1117",
    fg = "#8c827e"
  },
  BufferInactiveADDED = {
    bg = "#0f1117",
    fg = "#64534b"
  },
  BufferInactiveCHANGED = {
    bg = "#0f1117",
    fg = "#715261"
  },
  BufferInactiveDELETED = {
    bg = "#0f1117",
    fg = "#9c2134"
  },
  BufferInactiveERROR = {
    bg = "#0f1117",
    fg = "#b02d41"
  },
  BufferInactiveHINT = {
    bg = "#0f1117",
    fg = "#886c5e"
  },
  BufferInactiveINFO = {
    bg = "#0f1117",
    fg = "#8f6456"
  },
  BufferInactiveIndex = {
    bg = "#0f1117",
    fg = "#5A5F6B"
  },
  BufferInactiveMod = {
    bg = "#0f1117",
    fg = "#a24a32"
  },
  BufferInactiveSign = {
    bg = "#0f1117",
    fg = "#0A0B0F"
  },
  BufferInactiveTarget = {
    bg = "#0f1117",
    fg = "#C1263D"
  },
  BufferInactiveWARN = {
    bg = "#0f1117",
    fg = "#a24a32"
  },
  BufferLineIndicatorSelected = {
    fg = "#8B6475"
  },
  BufferOffset = {
    bg = "#07080B",
    fg = "#ACA09A"
  },
  BufferTabpageFill = {
    bg = "#14171e",
    fg = "#ACA09A"
  },
  BufferTabpages = {
    bg = "#07080B",
    fg = "NONE"
  },
  BufferVisible = {
    bg = "#07080B",
    fg = "#D9D2CB"
  },
  BufferVisibleADDED = {
    bg = "#07080B",
    fg = "#7B655A"
  },
  BufferVisibleCHANGED = {
    bg = "#07080B",
    fg = "#8B6475"
  },
  BufferVisibleDELETED = {
    bg = "#07080B",
    fg = "#C1263D"
  },
  BufferVisibleERROR = {
    bg = "#07080B",
    fg = "#D9364E"
  },
  BufferVisibleHINT = {
    bg = "#07080B",
    fg = "#A78472"
  },
  BufferVisibleINFO = {
    bg = "#07080B",
    fg = "#B07A68"
  },
  BufferVisibleIndex = {
    bg = "#07080B",
    fg = "#B07A68"
  },
  BufferVisibleMod = {
    bg = "#07080B",
    fg = "#C85A3B"
  },
  BufferVisibleSign = {
    bg = "#07080B",
    fg = "#B07A68"
  },
  BufferVisibleTarget = {
    bg = "#07080B",
    fg = "#C1263D"
  },
  BufferVisibleWARN = {
    bg = "#07080B",
    fg = "#C85A3B"
  },
  Character = {
    fg = "#7B655A"
  },
  CmpDocumentation = {
    bg = "#07080B",
    fg = "#D9D2CB"
  },
  CmpDocumentationBorder = {
    bg = "#07080B",
    fg = "#7D2430"
  },
  CmpGhostText = {
    fg = "#414652"
  },
  CmpItemAbbr = {
    bg = "NONE",
    fg = "#D9D2CB"
  },
  CmpItemAbbrDeprecated = {
    bg = "NONE",
    fg = "#5A5F6B",
    strikethrough = true
  },
  CmpItemAbbrMatch = {
    bg = "NONE",
    fg = "#8B5B54"
  },
  CmpItemAbbrMatchFuzzy = {
    bg = "NONE",
    fg = "#8B5B54"
  },
  CmpItemKindArray = "LspKindArray",
  CmpItemKindBoolean = "LspKindBoolean",
  CmpItemKindClass = "LspKindClass",
  CmpItemKindColor = "LspKindColor",
  CmpItemKindConstant = "LspKindConstant",
  CmpItemKindConstructor = "LspKindConstructor",
  CmpItemKindDefault = {
    bg = "NONE",
    fg = "#ACA09A"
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
    fg = "#6B6672"
  },
  CodeBlock = {
    bg = "#07080B"
  },
  CodeiumSuggestion = {
    fg = "#414652"
  },
  ColorColumn = {
    bg = "#050608"
  },
  Comment = {
    fg = "#6B6672",
    italic = true
  },
  ComplHint = {
    fg = "#414652"
  },
  Conceal = {
    fg = "#5A5F6B"
  },
  Constant = {
    fg = "#C85A3B"
  },
  CopilotAnnotation = {
    fg = "#414652"
  },
  CopilotSuggestion = {
    fg = "#414652"
  },
  CurSearch = "IncSearch",
  Cursor = {
    bg = "#D9D2CB",
    fg = "#0A0B0F"
  },
  CursorColumn = {
    bg = "#171A22"
  },
  CursorIM = {
    bg = "#D9D2CB",
    fg = "#0A0B0F"
  },
  CursorLine = {
    bg = "#171A22"
  },
  CursorLineNr = {
    bold = true,
    fg = "#C08A62"
  },
  DapStoppedLine = {
    bg = "#1d1313"
  },
  DashboardDesc = {
    fg = "#A78472"
  },
  DashboardFiles = {
    fg = "#6B5654"
  },
  DashboardFooter = {
    fg = "#8B5B54"
  },
  DashboardHeader = {
    fg = "#6B5654"
  },
  DashboardIcon = {
    fg = "#A78472"
  },
  DashboardKey = {
    fg = "#C85A3B"
  },
  DashboardMruIcon = {
    fg = "#724640"
  },
  DashboardMruTitle = {
    fg = "#A78472"
  },
  DashboardProjectIcon = {
    fg = "#C08A62"
  },
  DashboardProjectTitle = {
    fg = "#A78472"
  },
  DashboardProjectTitleIcon = {
    fg = "#C85A3B"
  },
  DashboardShortCut = {
    fg = "#A78472"
  },
  DashboardShortCutIcon = {
    fg = "#82514B"
  },
  Debug = {
    fg = "#C85A3B"
  },
  DefinitionCount = {
    fg = "#724640"
  },
  DefinitionIcon = {
    fg = "#6B5654"
  },
  Delimiter = "Special",
  DiagnosticError = {
    fg = "#D9364E"
  },
  DiagnosticHint = {
    fg = "#A78472"
  },
  DiagnosticInfo = {
    fg = "#B07A68"
  },
  DiagnosticInformation = "DiagnosticInfo",
  DiagnosticUnderlineError = {
    sp = "#D9364E",
    undercurl = true
  },
  DiagnosticUnderlineHint = {
    sp = "#A78472",
    undercurl = true
  },
  DiagnosticUnderlineInfo = {
    sp = "#B07A68",
    undercurl = true
  },
  DiagnosticUnderlineWarn = {
    sp = "#C85A3B",
    undercurl = true
  },
  DiagnosticUnnecessary = {
    fg = "#414652"
  },
  DiagnosticVirtualTextError = {
    bg = "#1f0f15",
    fg = "#D9364E"
  },
  DiagnosticVirtualTextHint = {
    bg = "#1a1719",
    fg = "#A78472"
  },
  DiagnosticVirtualTextInfo = {
    bg = "#1b1618",
    fg = "#B07A68"
  },
  DiagnosticVirtualTextWarn = {
    bg = "#1d1313",
    fg = "#C85A3B"
  },
  DiagnosticWarn = {
    fg = "#C85A3B"
  },
  DiagnosticWarning = "DiagnosticWarn",
  DiffAdd = {
    bg = "#262222"
  },
  DiffChange = {
    bg = "#0e0d11"
  },
  DiffDelete = {
    bg = "#2b0f16"
  },
  DiffText = {
    bg = "#261A1A"
  },
  Directory = {
    fg = "#B07A68"
  },
  EndOfBuffer = {
    fg = "#0A0B0F"
  },
  Error = {
    fg = "#D9364E"
  },
  ErrorMsg = {
    fg = "#D9364E"
  },
  FlashBackdrop = {
    fg = "#6B6672"
  },
  FlashLabel = {
    bg = "#B5604F",
    bold = true,
    fg = "#D9D2CB"
  },
  FloatBorder = {
    bg = "#07080B",
    fg = "#7D2430"
  },
  FloatTitle = {
    bg = "#07080B",
    fg = "#7D2430"
  },
  FoldColumn = {
    bg = "#0A0B0F",
    fg = "#6B6672"
  },
  Folded = {
    bg = "#5A5F6B",
    fg = "#8B5B54"
  },
  Foo = {
    bg = "#B5604F",
    fg = "#D9D2CB"
  },
  Function = {
    fg = "#B07A68"
  },
  FzfLuaBorder = {
    bg = "#07080B",
    fg = "#7D2430"
  },
  FzfLuaCursor = "IncSearch",
  FzfLuaDirPart = {
    fg = "#ACA09A"
  },
  FzfLuaFilePart = "FzfLuaFzfNormal",
  FzfLuaFzfCursorLine = "Visual",
  FzfLuaFzfNormal = {
    fg = "#D9D2CB"
  },
  FzfLuaFzfPointer = {
    fg = "#B5604F"
  },
  FzfLuaFzfSeparator = {
    bg = "#07080B",
    fg = "#C85A3B"
  },
  FzfLuaHeaderBind = "@punctuation.special",
  FzfLuaHeaderText = "Title",
  FzfLuaNormal = {
    bg = "#07080B",
    fg = "#D9D2CB"
  },
  FzfLuaPath = "Directory",
  FzfLuaPreviewTitle = {
    bg = "#07080B",
    fg = "#7D2430"
  },
  FzfLuaTitle = {
    bg = "#07080B",
    fg = "#C85A3B"
  },
  GitGutterAdd = {
    fg = "#7B655A"
  },
  GitGutterAddLineNr = {
    fg = "#7B655A"
  },
  GitGutterChange = {
    fg = "#8B6475"
  },
  GitGutterChangeLineNr = {
    fg = "#8B6475"
  },
  GitGutterDelete = {
    fg = "#C1263D"
  },
  GitGutterDeleteLineNr = {
    fg = "#C1263D"
  },
  GitSignsAdd = {
    fg = "#7B655A"
  },
  GitSignsChange = {
    fg = "#8B6475"
  },
  GitSignsDelete = {
    fg = "#C1263D"
  },
  GlyphPalette1 = {
    fg = "#D9364E"
  },
  GlyphPalette2 = {
    fg = "#7B655A"
  },
  GlyphPalette3 = {
    fg = "#C08A62"
  },
  GlyphPalette4 = {
    fg = "#6B5654"
  },
  GlyphPalette6 = {
    fg = "#9A7B67"
  },
  GlyphPalette7 = {
    fg = "#D9D2CB"
  },
  GlyphPalette9 = {
    fg = "#C1263D"
  },
  GrugFarHelpHeader = {
    fg = "#6B6672"
  },
  GrugFarHelpHeaderKey = {
    fg = "#A78472"
  },
  GrugFarInputLabel = {
    fg = "#8B5B54"
  },
  GrugFarInputPlaceholder = {
    fg = "#5A5F6B"
  },
  GrugFarResultsChangeIndicator = {
    fg = "#8B6475"
  },
  GrugFarResultsHeader = {
    fg = "#C85A3B"
  },
  GrugFarResultsLineColumn = {
    fg = "#5A5F6B"
  },
  GrugFarResultsLineNo = {
    fg = "#5A5F6B"
  },
  GrugFarResultsMatch = {
    bg = "#C1263D",
    fg = "#050608"
  },
  GrugFarResultsStats = {
    fg = "#6B5654"
  },
  Headline = "Headline1",
  Headline1 = {
    bg = "#130c11"
  },
  Headline2 = {
    bg = "#140f11"
  },
  Headline3 = {
    bg = "#131113"
  },
  Headline4 = {
    bg = "#101013"
  },
  Headline5 = {
    bg = "#100f13"
  },
  Headline6 = {
    bg = "#121114"
  },
  Headline7 = {
    bg = "#100f12"
  },
  Headline8 = {
    bg = "#0f0e11"
  },
  HopNextKey = {
    bold = true,
    fg = "#B5604F"
  },
  HopNextKey1 = {
    bold = true,
    fg = "#B07A68"
  },
  HopNextKey2 = {
    fg = "#6e4e44"
  },
  HopUnmatched = {
    fg = "#5A5F6B"
  },
  IblIndent = {
    fg = "#5A5F6B",
    nocombine = true
  },
  IblScope = {
    fg = "#8B5B54",
    nocombine = true
  },
  Identifier = {
    fg = "#82514B"
  },
  IlluminatedWordRead = {
    bg = "#2e2623",
    fg = "#F3E8E2"
  },
  IlluminatedWordText = {
    bg = "#322925",
    fg = "#F3E8E2"
  },
  IlluminatedWordWrite = {
    bg = "#3b302a",
    fg = "#F3E8E2"
  },
  IncSearch = {
    bg = "#C08A62",
    fg = "#050608"
  },
  IndentBlanklineChar = {
    fg = "#5A5F6B",
    nocombine = true
  },
  IndentBlanklineContextChar = {
    fg = "#8B5B54",
    nocombine = true
  },
  IndentLine = {
    fg = "#5A5F6B",
    nocombine = true
  },
  IndentLineCurrent = {
    fg = "#8B5B54",
    nocombine = true
  },
  Italic = {
    fg = "#D9D2CB",
    italic = true
  },
  Keyword = {
    fg = "#C1263D",
    italic = true
  },
  LazyProgressDone = {
    bold = true,
    fg = "#B5604F"
  },
  LazyProgressTodo = {
    bold = true,
    fg = "#5A5F6B"
  },
  LeapBackdrop = {
    fg = "#6B6672"
  },
  LeapLabel = {
    bold = true,
    fg = "#B5604F"
  },
  LeapMatch = {
    bg = "#B5604F",
    bold = true,
    fg = "#D9D2CB"
  },
  LineNr = {
    fg = "#5A5F6B"
  },
  LineNrAbove = {
    fg = "#5A5F6B"
  },
  LineNrBelow = {
    fg = "#5A5F6B"
  },
  LspCodeLens = {
    fg = "#6B6672"
  },
  LspFloatWinBorder = {
    fg = "#7D2430"
  },
  LspFloatWinNormal = {
    bg = "#07080B"
  },
  LspInfoBorder = {
    bg = "#07080B",
    fg = "#7D2430"
  },
  LspInlayHint = {
    bg = "#0d0d10",
    fg = "#5A5F6B"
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
    bg = "#2e2623",
    fg = "#F3E8E2"
  },
  LspReferenceText = {
    bg = "#322925",
    fg = "#F3E8E2"
  },
  LspReferenceWrite = {
    bg = "#3b302a",
    fg = "#F3E8E2"
  },
  LspSagaBorderTitle = {
    fg = "#A78472"
  },
  LspSagaCodeActionBorder = {
    fg = "#6B5654"
  },
  LspSagaCodeActionContent = {
    fg = "#724640"
  },
  LspSagaCodeActionTitle = {
    fg = "#8B5B54"
  },
  LspSagaDefPreviewBorder = {
    fg = "#7B655A"
  },
  LspSagaFinderSelection = {
    fg = "#2B1A15"
  },
  LspSagaHoverBorder = {
    fg = "#6B5654"
  },
  LspSagaRenameBorder = {
    fg = "#7B655A"
  },
  LspSagaSignatureHelpBorder = {
    fg = "#C1263D"
  },
  LspSignatureActiveParameter = {
    bg = "#322925",
    bold = true,
    fg = "#F3E8E2"
  },
  MatchParen = {
    bold = true,
    fg = "#C08A62"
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
    bg = "#322925",
    fg = "#F3E8E2"
  },
  MiniCursorwordCurrent = {
    bg = "#3b302a",
    fg = "#F3E8E2"
  },
  MiniDepsChangeAdded = "diffAdded",
  MiniDepsChangeRemoved = "diffRemoved",
  MiniDepsHint = "DiagnosticHint",
  MiniDepsInfo = "DiagnosticInfo",
  MiniDepsMsgBreaking = "DiagnosticWarn",
  MiniDepsPlaceholder = "Comment",
  MiniDepsTitle = "Title",
  MiniDepsTitleError = {
    bg = "#C1263D",
    fg = "#050608"
  },
  MiniDepsTitleSame = "Comment",
  MiniDepsTitleUpdate = {
    bg = "#7B655A",
    fg = "#050608"
  },
  MiniDiffOverAdd = "DiffAdd",
  MiniDiffOverChange = "DiffText",
  MiniDiffOverContext = "DiffChange",
  MiniDiffOverDelete = "DiffDelete",
  MiniDiffSignAdd = {
    fg = "#7B655A"
  },
  MiniDiffSignChange = {
    fg = "#8B6475"
  },
  MiniDiffSignDelete = {
    fg = "#C1263D"
  },
  MiniFilesBorder = "FloatBorder",
  MiniFilesBorderModified = "DiagnosticFloatingWarn",
  MiniFilesCursorLine = "CursorLine",
  MiniFilesDirectory = "Directory",
  MiniFilesFile = {
    fg = "#D9D2CB"
  },
  MiniFilesNormal = "NormalFloat",
  MiniFilesTitle = "FloatTitle",
  MiniFilesTitleFocused = {
    bg = "#07080B",
    bold = true,
    fg = "#7D2430"
  },
  MiniHipatternsFixme = {
    bg = "#D9364E",
    bold = true,
    fg = "#050608"
  },
  MiniHipatternsHack = {
    bg = "#C85A3B",
    bold = true,
    fg = "#050608"
  },
  MiniHipatternsNote = {
    bg = "#A78472",
    bold = true,
    fg = "#050608"
  },
  MiniHipatternsTodo = {
    bg = "#B07A68",
    bold = true,
    fg = "#050608"
  },
  MiniIconsAzure = {
    fg = "#B07A68"
  },
  MiniIconsBlue = {
    fg = "#6B5654"
  },
  MiniIconsCyan = {
    fg = "#7B6157"
  },
  MiniIconsGreen = {
    fg = "#7B655A"
  },
  MiniIconsGrey = {
    fg = "#D9D2CB"
  },
  MiniIconsOrange = {
    fg = "#C85A3B"
  },
  MiniIconsPurple = {
    fg = "#724640"
  },
  MiniIconsRed = {
    fg = "#C1263D"
  },
  MiniIconsYellow = {
    fg = "#C08A62"
  },
  MiniIndentscopePrefix = {
    nocombine = true
  },
  MiniIndentscopeSymbol = {
    fg = "#8B5B54",
    nocombine = true
  },
  MiniJump = {
    bg = "#B5604F",
    fg = "#ffffff"
  },
  MiniJump2dDim = "Comment",
  MiniJump2dSpot = {
    bold = true,
    fg = "#B5604F",
    nocombine = true
  },
  MiniJump2dSpotAhead = {
    bg = "#07080B",
    fg = "#A78472",
    nocombine = true
  },
  MiniJump2dSpotUnique = {
    bold = true,
    fg = "#C85A3B",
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
    bg = "#07080B",
    fg = "#A78472"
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
    bg = "#07080B",
    fg = "#B07A68"
  },
  MiniStarterCurrent = {
    nocombine = true
  },
  MiniStarterFooter = {
    fg = "#C08A62",
    italic = true
  },
  MiniStarterHeader = {
    fg = "#6B5654"
  },
  MiniStarterInactive = {
    fg = "#6B6672",
    italic = true
  },
  MiniStarterItem = {
    bg = "#0A0B0F",
    fg = "#D9D2CB"
  },
  MiniStarterItemBullet = {
    fg = "#7D2430"
  },
  MiniStarterItemPrefix = {
    fg = "#C85A3B"
  },
  MiniStarterQuery = {
    fg = "#B07A68"
  },
  MiniStarterSection = {
    fg = "#8B5B54"
  },
  MiniStatuslineDevinfo = {
    bg = "#5A5F6B",
    fg = "#ACA09A"
  },
  MiniStatuslineFileinfo = {
    bg = "#5A5F6B",
    fg = "#ACA09A"
  },
  MiniStatuslineFilename = {
    bg = "#171A22",
    fg = "#ACA09A"
  },
  MiniStatuslineInactive = {
    bg = "#07080B",
    fg = "#6B5654"
  },
  MiniStatuslineModeCommand = {
    bg = "#C08A62",
    bold = true,
    fg = "#050608"
  },
  MiniStatuslineModeInsert = {
    bg = "#7B655A",
    bold = true,
    fg = "#050608"
  },
  MiniStatuslineModeNormal = {
    bg = "#6B5654",
    bold = true,
    fg = "#050608"
  },
  MiniStatuslineModeOther = {
    bg = "#7B6157",
    bold = true,
    fg = "#050608"
  },
  MiniStatuslineModeReplace = {
    bg = "#C1263D",
    bold = true,
    fg = "#050608"
  },
  MiniStatuslineModeVisual = {
    bg = "#82514B",
    bold = true,
    fg = "#050608"
  },
  MiniSurround = {
    bg = "#C85A3B",
    fg = "#050608"
  },
  MiniTablineCurrent = {
    bg = "#5A5F6B",
    fg = "#D9D2CB"
  },
  MiniTablineFill = {
    bg = "#050608"
  },
  MiniTablineHidden = {
    bg = "#07080B",
    fg = "#6B6672"
  },
  MiniTablineModifiedCurrent = {
    bg = "#5A5F6B",
    fg = "#C85A3B"
  },
  MiniTablineModifiedHidden = {
    bg = "#07080B",
    fg = "#8f422e"
  },
  MiniTablineModifiedVisible = {
    bg = "#07080B",
    fg = "#C85A3B"
  },
  MiniTablineTabpagesection = {
    bg = "#5A5F6B",
    fg = "NONE"
  },
  MiniTablineVisible = {
    bg = "#07080B",
    fg = "#D9D2CB"
  },
  MiniTestEmphasis = {
    bold = true
  },
  MiniTestFail = {
    bold = true,
    fg = "#C1263D"
  },
  MiniTestPass = {
    bold = true,
    fg = "#7B655A"
  },
  MiniTrailspace = {
    bg = "#C1263D"
  },
  ModeMsg = {
    bold = true,
    fg = "#ACA09A"
  },
  MoreMsg = {
    fg = "#8B5B54"
  },
  MsgArea = {
    fg = "#ACA09A"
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
    fg = "#D9D2CB"
  },
  NavicText = {
    bg = "NONE",
    fg = "#D9D2CB"
  },
  NeoTreeDimText = {
    fg = "#5A5F6B"
  },
  NeoTreeFileName = {
    fg = "#ACA09A"
  },
  NeoTreeGitModified = {
    fg = "#C85A3B"
  },
  NeoTreeGitStaged = {
    fg = "#9A7B67"
  },
  NeoTreeGitUntracked = {
    fg = "#82514B"
  },
  NeoTreeNormal = {
    bg = "#07080B",
    fg = "#ACA09A"
  },
  NeoTreeNormalNC = {
    bg = "#07080B",
    fg = "#ACA09A"
  },
  NeoTreeTabActive = {
    bg = "#07080B",
    bold = true,
    fg = "#6B5654"
  },
  NeoTreeTabInactive = {
    bg = "#060609",
    fg = "#6B6672"
  },
  NeoTreeTabSeparatorActive = {
    bg = "#07080B",
    fg = "#6B5654"
  },
  NeoTreeTabSeparatorInactive = {
    bg = "#060609",
    fg = "#0A0B0F"
  },
  NeogitBranch = {
    fg = "#82514B"
  },
  NeogitDiffAddHighlight = {
    bg = "#262222",
    fg = "#7B655A"
  },
  NeogitDiffContextHighlight = {
    bg = "#32353d",
    fg = "#ACA09A"
  },
  NeogitDiffDeleteHighlight = {
    bg = "#2b0f16",
    fg = "#C1263D"
  },
  NeogitHunkHeader = {
    bg = "#171A22",
    fg = "#D9D2CB"
  },
  NeogitHunkHeaderHighlight = {
    bg = "#5A5F6B",
    fg = "#6B5654"
  },
  NeogitRemote = {
    fg = "#724640"
  },
  NeotestAdapterName = {
    bold = true,
    fg = "#724640"
  },
  NeotestBorder = {
    fg = "#6B5654"
  },
  NeotestDir = {
    fg = "#6B5654"
  },
  NeotestExpandMarker = {
    fg = "#ACA09A"
  },
  NeotestFailed = {
    fg = "#C1263D"
  },
  NeotestFile = {
    fg = "#7B6157"
  },
  NeotestFocused = {
    fg = "#C08A62"
  },
  NeotestIndent = {
    fg = "#ACA09A"
  },
  NeotestMarked = {
    fg = "#6B5654"
  },
  NeotestNamespace = {
    fg = "#A78472"
  },
  NeotestPassed = {
    fg = "#7B655A"
  },
  NeotestRunning = {
    fg = "#C08A62"
  },
  NeotestSkipped = {
    fg = "#6B5654"
  },
  NeotestTarget = {
    fg = "#6B5654"
  },
  NeotestTest = {
    fg = "#ACA09A"
  },
  NeotestWinSelect = {
    fg = "#6B5654"
  },
  NoiceCmdlineIconInput = {
    fg = "#C08A62"
  },
  NoiceCmdlineIconLua = {
    fg = "#8B5B54"
  },
  NoiceCmdlinePopupBorderInput = {
    fg = "#C08A62"
  },
  NoiceCmdlinePopupBorderLua = {
    fg = "#8B5B54"
  },
  NoiceCmdlinePopupTitleInput = {
    fg = "#C08A62"
  },
  NoiceCmdlinePopupTitleLua = {
    fg = "#8B5B54"
  },
  NoiceCompletionItemKindArray = "LspKindArray",
  NoiceCompletionItemKindBoolean = "LspKindBoolean",
  NoiceCompletionItemKindClass = "LspKindClass",
  NoiceCompletionItemKindColor = "LspKindColor",
  NoiceCompletionItemKindConstant = "LspKindConstant",
  NoiceCompletionItemKindConstructor = "LspKindConstructor",
  NoiceCompletionItemKindDefault = {
    bg = "NONE",
    fg = "#ACA09A"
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
    fg = "#5A5F6B"
  },
  Normal = {
    bg = "#0A0B0F",
    fg = "#D9D2CB"
  },
  NormalFloat = {
    bg = "#07080B",
    fg = "#D9D2CB"
  },
  NormalNC = {
    bg = "#0A0B0F",
    fg = "#D9D2CB"
  },
  NormalSB = {
    bg = "#07080B",
    fg = "#ACA09A"
  },
  NotifyBackground = {
    bg = "#0A0B0F",
    fg = "#D9D2CB"
  },
  NotifyDEBUGBody = {
    bg = "#0A0B0F",
    fg = "#D9D2CB"
  },
  NotifyDEBUGBorder = {
    bg = "#0A0B0F",
    fg = "#27262d"
  },
  NotifyDEBUGIcon = {
    fg = "#6B6672"
  },
  NotifyDEBUGTitle = {
    fg = "#6B6672"
  },
  NotifyERRORBody = {
    bg = "#0A0B0F",
    fg = "#D9D2CB"
  },
  NotifyERRORBorder = {
    bg = "#0A0B0F",
    fg = "#481822"
  },
  NotifyERRORIcon = {
    fg = "#D9364E"
  },
  NotifyERRORTitle = {
    fg = "#D9364E"
  },
  NotifyINFOBody = {
    bg = "#0A0B0F",
    fg = "#D9D2CB"
  },
  NotifyINFOBorder = {
    bg = "#0A0B0F",
    fg = "#3c2c2a"
  },
  NotifyINFOIcon = {
    fg = "#B07A68"
  },
  NotifyINFOTitle = {
    fg = "#B07A68"
  },
  NotifyTRACEBody = {
    bg = "#0A0B0F",
    fg = "#D9D2CB"
  },
  NotifyTRACEBorder = {
    bg = "#0A0B0F",
    fg = "#291d1e"
  },
  NotifyTRACEIcon = {
    fg = "#724640"
  },
  NotifyTRACETitle = {
    fg = "#724640"
  },
  NotifyWARNBody = {
    bg = "#0A0B0F",
    fg = "#D9D2CB"
  },
  NotifyWARNBorder = {
    bg = "#0A0B0F",
    fg = "#43231c"
  },
  NotifyWARNIcon = {
    fg = "#C85A3B"
  },
  NotifyWARNTitle = {
    fg = "#C85A3B"
  },
  NvimTreeFolderIcon = {
    bg = "NONE",
    fg = "#6B5654"
  },
  NvimTreeGitDeleted = {
    fg = "#C1263D"
  },
  NvimTreeGitDirty = {
    fg = "#8B6475"
  },
  NvimTreeGitNew = {
    fg = "#7B655A"
  },
  NvimTreeImageFile = {
    fg = "#ACA09A"
  },
  NvimTreeIndentMarker = {
    fg = "#5A5F6B"
  },
  NvimTreeNormal = {
    bg = "#07080B",
    fg = "#ACA09A"
  },
  NvimTreeNormalNC = {
    bg = "#07080B",
    fg = "#ACA09A"
  },
  NvimTreeOpenedFile = {
    bg = "#171A22"
  },
  NvimTreeRootFolder = {
    bold = true,
    fg = "#6B5654"
  },
  NvimTreeSpecialFile = {
    fg = "#724640",
    underline = true
  },
  NvimTreeSymlink = {
    fg = "#6B5654"
  },
  NvimTreeWinSeparator = {
    bg = "#07080B",
    fg = "#07080B"
  },
  OctoDetailsLabel = {
    bold = true,
    fg = "#8B5B54"
  },
  OctoDetailsValue = "@variable.member",
  OctoDirty = {
    bold = true,
    fg = "#C85A3B"
  },
  OctoIssueTitle = {
    bold = true,
    fg = "#724640"
  },
  OctoStateChangesRequested = "DiagnosticVirtualTextWarn",
  OctoStateClosed = "DiagnosticVirtualTextError",
  OctoStateMerged = {
    bg = "#161215",
    fg = "#82514B"
  },
  OctoStateOpen = "DiagnosticVirtualTextHint",
  OctoStatePending = "DiagnosticVirtualTextWarn",
  OctoStatusColumn = {
    fg = "#8B5B54"
  },
  Operator = {
    fg = "#664A46"
  },
  Pmenu = {
    bg = "#07080B",
    fg = "#D9D2CB"
  },
  PmenuMatch = {
    bg = "#07080B",
    fg = "#B07A68"
  },
  PmenuMatchSel = {
    bg = "#3b302a",
    fg = "#F3E8E2"
  },
  PmenuSbar = {
    bg = "#121215"
  },
  PmenuSel = {
    bg = "#3b302a",
    fg = "#F3E8E2"
  },
  PmenuThumb = {
    bg = "#5A5F6B"
  },
  PreProc = {
    fg = "#A78472"
  },
  Question = {
    fg = "#B07A68"
  },
  QuickFixLine = {
    bg = "#2B1A15",
    bold = true
  },
  RainbowDelimiterBlue = {
    fg = "#6B5654"
  },
  RainbowDelimiterCyan = {
    fg = "#A78472"
  },
  RainbowDelimiterGreen = {
    fg = "#7B655A"
  },
  RainbowDelimiterOrange = {
    fg = "#C85A3B"
  },
  RainbowDelimiterRed = {
    fg = "#C1263D"
  },
  RainbowDelimiterViolet = {
    fg = "#724640"
  },
  RainbowDelimiterYellow = {
    fg = "#C08A62"
  },
  ReferencesCount = {
    fg = "#724640"
  },
  ReferencesIcon = {
    fg = "#6B5654"
  },
  RenderMarkdownBullet = {
    fg = "#C85A3B"
  },
  RenderMarkdownCode = {
    bg = "#07080B"
  },
  RenderMarkdownCodeInline = "@markup.raw.markdown_inline",
  RenderMarkdownDash = {
    fg = "#C85A3B"
  },
  RenderMarkdownH1Bg = {
    bg = "#1c0e14"
  },
  RenderMarkdownH1Fg = {
    bold = true,
    fg = "#C1263D"
  },
  RenderMarkdownH2Bg = {
    bg = "#1d1313"
  },
  RenderMarkdownH2Fg = {
    bold = true,
    fg = "#C85A3B"
  },
  RenderMarkdownH3Bg = {
    bg = "#1c1817"
  },
  RenderMarkdownH3Fg = {
    bold = true,
    fg = "#C08A62"
  },
  RenderMarkdownH4Bg = {
    bg = "#151417"
  },
  RenderMarkdownH4Fg = {
    bold = true,
    fg = "#7B655A"
  },
  RenderMarkdownH5Bg = {
    bg = "#151416"
  },
  RenderMarkdownH5Fg = {
    bold = true,
    fg = "#7B6157"
  },
  RenderMarkdownH6Bg = {
    bg = "#1a1719"
  },
  RenderMarkdownH6Fg = {
    bold = true,
    fg = "#A78472"
  },
  RenderMarkdownH7Bg = {
    bg = "#171316"
  },
  RenderMarkdownH7Fg = {
    bold = true,
    fg = "#8B5B54"
  },
  RenderMarkdownH8Bg = {
    bg = "#141114"
  },
  RenderMarkdownH8Fg = {
    bold = true,
    fg = "#724640"
  },
  RenderMarkdownTableHead = {
    fg = "#C1263D"
  },
  RenderMarkdownTableRow = {
    fg = "#C85A3B"
  },
  ScrollbarError = {
    bg = "NONE",
    fg = "#D9364E"
  },
  ScrollbarErrorHandle = {
    bg = "#171A22",
    fg = "#D9364E"
  },
  ScrollbarHandle = {
    bg = "#171A22",
    fg = "NONE"
  },
  ScrollbarHint = {
    bg = "NONE",
    fg = "#A78472"
  },
  ScrollbarHintHandle = {
    bg = "#171A22",
    fg = "#A78472"
  },
  ScrollbarInfo = {
    bg = "NONE",
    fg = "#B07A68"
  },
  ScrollbarInfoHandle = {
    bg = "#171A22",
    fg = "#B07A68"
  },
  ScrollbarMisc = {
    bg = "NONE",
    fg = "#724640"
  },
  ScrollbarMiscHandle = {
    bg = "#171A22",
    fg = "#724640"
  },
  ScrollbarSearch = {
    bg = "NONE",
    fg = "#C85A3B"
  },
  ScrollbarSearchHandle = {
    bg = "#171A22",
    fg = "#C85A3B"
  },
  ScrollbarWarn = {
    bg = "NONE",
    fg = "#C85A3B"
  },
  ScrollbarWarnHandle = {
    bg = "#171A22",
    fg = "#C85A3B"
  },
  Search = {
    bg = "#4A171D",
    fg = "#D9D2CB"
  },
  SidekickDiffAdd = "DiffAdd",
  SidekickDiffContext = "DiffChange",
  SidekickDiffDelete = "DiffDelete",
  SidekickSignAdd = {
    fg = "#7B655A"
  },
  SidekickSignChange = {
    fg = "#8B6475"
  },
  SidekickSignDelete = {
    fg = "#C1263D"
  },
  SignColumn = {
    bg = "#0A0B0F",
    fg = "#5A5F6B"
  },
  SignColumnSB = {
    bg = "#07080B",
    fg = "#5A5F6B"
  },
  SnacksDashboardDesc = {
    fg = "#A78472"
  },
  SnacksDashboardDir = {
    fg = "#5A5F6B"
  },
  SnacksDashboardFooter = {
    fg = "#8B5B54"
  },
  SnacksDashboardHeader = {
    fg = "#6B5654"
  },
  SnacksDashboardIcon = {
    fg = "#8B5B54"
  },
  SnacksDashboardKey = {
    fg = "#C85A3B"
  },
  SnacksDashboardSpecial = {
    fg = "#724640"
  },
  SnacksDiffLabel = {
    bold = true,
    fg = "#8B5B54"
  },
  SnacksFooterDesc = "SnacksProfilerBadgeInfo",
  SnacksFooterKey = "SnacksProfilerIconInfo",
  SnacksGhDiffHeader = {
    bg = "#171316",
    fg = "#8B5B54"
  },
  SnacksGhLabel = {
    bold = true,
    fg = "#8B5B54"
  },
  SnacksIndent = {
    fg = "#5A5F6B",
    nocombine = true
  },
  SnacksIndent1 = {
    fg = "#C1263D",
    nocombine = true
  },
  SnacksIndent2 = {
    fg = "#C85A3B",
    nocombine = true
  },
  SnacksIndent3 = {
    fg = "#C08A62",
    nocombine = true
  },
  SnacksIndent4 = {
    fg = "#7B655A",
    nocombine = true
  },
  SnacksIndent5 = {
    fg = "#7B6157",
    nocombine = true
  },
  SnacksIndent6 = {
    fg = "#A78472",
    nocombine = true
  },
  SnacksIndent7 = {
    fg = "#8B5B54",
    nocombine = true
  },
  SnacksIndent8 = {
    fg = "#724640",
    nocombine = true
  },
  SnacksIndentScope = {
    fg = "#8B5B54",
    nocombine = true
  },
  SnacksInputBorder = {
    fg = "#C08A62"
  },
  SnacksInputIcon = {
    fg = "#8B5B54"
  },
  SnacksInputTitle = {
    fg = "#C08A62"
  },
  SnacksNotifierBorderDebug = {
    bg = "#0A0B0F",
    fg = "#312f37"
  },
  SnacksNotifierBorderError = {
    bg = "#0A0B0F",
    fg = "#5d1c28"
  },
  SnacksNotifierBorderInfo = {
    bg = "#0A0B0F",
    fg = "#4c3733"
  },
  SnacksNotifierBorderTrace = {
    bg = "#0A0B0F",
    fg = "#342323"
  },
  SnacksNotifierBorderWarn = {
    bg = "#0A0B0F",
    fg = "#562b21"
  },
  SnacksNotifierDebug = {
    bg = "#0A0B0F",
    fg = "#D9D2CB"
  },
  SnacksNotifierError = {
    bg = "#0A0B0F",
    fg = "#D9D2CB"
  },
  SnacksNotifierIconDebug = {
    fg = "#6B6672"
  },
  SnacksNotifierIconError = {
    fg = "#D9364E"
  },
  SnacksNotifierIconInfo = {
    fg = "#B07A68"
  },
  SnacksNotifierIconTrace = {
    fg = "#724640"
  },
  SnacksNotifierIconWarn = {
    fg = "#C85A3B"
  },
  SnacksNotifierInfo = {
    bg = "#0A0B0F",
    fg = "#D9D2CB"
  },
  SnacksNotifierTitleDebug = {
    fg = "#6B6672"
  },
  SnacksNotifierTitleError = {
    fg = "#D9364E"
  },
  SnacksNotifierTitleInfo = {
    fg = "#B07A68"
  },
  SnacksNotifierTitleTrace = {
    fg = "#724640"
  },
  SnacksNotifierTitleWarn = {
    fg = "#C85A3B"
  },
  SnacksNotifierTrace = {
    bg = "#0A0B0F",
    fg = "#D9D2CB"
  },
  SnacksNotifierWarn = {
    bg = "#0A0B0F",
    fg = "#D9D2CB"
  },
  SnacksPickerBoxTitle = {
    bg = "#07080B",
    fg = "#C85A3B"
  },
  SnacksPickerInputBorder = {
    bg = "#07080B",
    fg = "#C85A3B"
  },
  SnacksPickerInputTitle = {
    bg = "#07080B",
    fg = "#C85A3B"
  },
  SnacksPickerPickWin = {
    bg = "#4A171D",
    bold = true,
    fg = "#D9D2CB"
  },
  SnacksPickerPickWinCurrent = {
    bg = "#B5604F",
    bold = true,
    fg = "#D9D2CB"
  },
  SnacksPickerSelected = {
    fg = "#B5604F"
  },
  SnacksPickerToggle = "SnacksProfilerBadgeInfo",
  SnacksProfilerBadgeInfo = {
    bg = "#171316",
    fg = "#8B5B54"
  },
  SnacksProfilerBadgeTrace = {
    bg = "#0d0d10",
    fg = "#5A5F6B"
  },
  SnacksProfilerIconInfo = {
    bg = "#312324",
    fg = "#8B5B54"
  },
  SnacksProfilerIconTrace = {
    bg = "#121012",
    fg = "#5A5F6B"
  },
  SnacksZenIcon = {
    fg = "#724640"
  },
  Sneak = {
    bg = "#82514B",
    fg = "#171A22"
  },
  SneakScope = {
    bg = "#2B1A15"
  },
  Special = {
    fg = "#B07A68"
  },
  SpecialKey = {
    fg = "#5A5F6B"
  },
  SpellBad = {
    sp = "#D9364E",
    undercurl = true
  },
  SpellCap = {
    sp = "#C85A3B",
    undercurl = true
  },
  SpellLocal = {
    sp = "#B07A68",
    undercurl = true
  },
  SpellRare = {
    sp = "#A78472",
    undercurl = true
  },
  Statement = {
    fg = "#724640"
  },
  StatusLine = {
    bg = "#07080B",
    fg = "#ACA09A"
  },
  StatusLineNC = {
    bg = "#07080B",
    fg = "#5A5F6B"
  },
  String = {
    fg = "#7B655A"
  },
  Substitute = {
    bg = "#C1263D",
    fg = "#050608"
  },
  SupermavenSuggestion = {
    fg = "#414652"
  },
  TabLine = {
    bg = "#07080B",
    fg = "#5A5F6B"
  },
  TabLineFill = {
    bg = "#050608"
  },
  TabLineSel = {
    bg = "#B07A68",
    fg = "#050608"
  },
  TargetWord = {
    fg = "#A78472"
  },
  TelescopeBorder = {
    bg = "#07080B",
    fg = "#7D2430"
  },
  TelescopeNormal = {
    bg = "#07080B",
    fg = "#D9D2CB"
  },
  TelescopePromptBorder = {
    bg = "#07080B",
    fg = "#C85A3B"
  },
  TelescopePromptTitle = {
    bg = "#07080B",
    fg = "#C85A3B"
  },
  TelescopeResultsComment = {
    fg = "#6B6672"
  },
  Title = {
    bold = true,
    fg = "#B07A68"
  },
  Todo = {
    bg = "#C08A62",
    fg = "#0A0B0F"
  },
  TreesitterContext = {
    bg = "#4a4e59"
  },
  TroubleCount = {
    bg = "#5A5F6B",
    fg = "#82514B"
  },
  TroubleNormal = {
    bg = "#07080B",
    fg = "#D9D2CB"
  },
  TroubleText = {
    fg = "#ACA09A"
  },
  Type = {
    fg = "#B07A68"
  },
  Underlined = {
    underline = true
  },
  VertSplit = {
    fg = "#22252E"
  },
  VimwikiHR = {
    bg = "NONE",
    fg = "#C08A62"
  },
  VimwikiHeader1 = {
    bg = "NONE",
    bold = true,
    fg = "#C1263D"
  },
  VimwikiHeader2 = {
    bg = "NONE",
    bold = true,
    fg = "#C85A3B"
  },
  VimwikiHeader3 = {
    bg = "NONE",
    bold = true,
    fg = "#C08A62"
  },
  VimwikiHeader4 = {
    bg = "NONE",
    bold = true,
    fg = "#7B655A"
  },
  VimwikiHeader5 = {
    bg = "NONE",
    bold = true,
    fg = "#7B6157"
  },
  VimwikiHeader6 = {
    bg = "NONE",
    bold = true,
    fg = "#A78472"
  },
  VimwikiHeader7 = {
    bg = "NONE",
    bold = true,
    fg = "#8B5B54"
  },
  VimwikiHeader8 = {
    bg = "NONE",
    bold = true,
    fg = "#724640"
  },
  VimwikiHeaderChar = {
    bg = "NONE",
    fg = "#C08A62"
  },
  VimwikiLink = {
    bg = "NONE",
    fg = "#6B5654"
  },
  VimwikiList = {
    bg = "NONE",
    fg = "#C85A3B"
  },
  VimwikiMarkers = {
    bg = "NONE",
    fg = "#6B5654"
  },
  VimwikiTag = {
    bg = "NONE",
    fg = "#7B655A"
  },
  Visual = {
    bg = "#2B1A15",
    fg = "#F3E8E2"
  },
  VisualNOS = {
    bg = "#2B1A15",
    fg = "#F3E8E2"
  },
  WarningMsg = {
    fg = "#C85A3B"
  },
  WhichKey = {
    fg = "#A78472"
  },
  WhichKeyDesc = {
    fg = "#82514B"
  },
  WhichKeyGroup = {
    fg = "#6B5654"
  },
  WhichKeyNormal = {
    bg = "#07080B"
  },
  WhichKeySeparator = {
    fg = "#6B6672"
  },
  WhichKeyValue = {
    fg = "#ACA09A"
  },
  Whitespace = {
    fg = "#5A5F6B"
  },
  WildMenu = {
    bg = "#2B1A15"
  },
  WinBar = "StatusLine",
  WinBarNC = "StatusLineNC",
  WinSeparator = {
    bold = true,
    fg = "#22252E"
  },
  YankyPut = "Search",
  YankyYanked = "IncSearch",
  debugBreakpoint = {
    bg = "#1b1618",
    fg = "#B07A68"
  },
  debugPC = {
    bg = "#07080B"
  },
  diffAdded = {
    bg = "#262222",
    fg = "#7B655A"
  },
  diffChanged = {
    bg = "#0e0d11",
    fg = "#8B6475"
  },
  diffFile = {
    fg = "#B07A68"
  },
  diffIndexLine = {
    fg = "#82514B"
  },
  diffLine = {
    fg = "#6B6672"
  },
  diffNewFile = {
    bg = "#262222",
    fg = "#B07A68"
  },
  diffOldFile = {
    bg = "#2b0f16",
    fg = "#B07A68"
  },
  diffRemoved = {
    bg = "#2b0f16",
    fg = "#C1263D"
  },
  dosIniLabel = "@property",
  healthError = {
    fg = "#D9364E"
  },
  healthSuccess = {
    fg = "#9A7B67"
  },
  healthWarning = {
    fg = "#C85A3B"
  },
  helpCommand = {
    bg = "#414652",
    fg = "#B07A68"
  },
  helpExample = {
    fg = "#6B6672"
  },
  htmlH1 = {
    bold = true,
    fg = "#B5604F"
  },
  htmlH2 = {
    bold = true,
    fg = "#B07A68"
  },
  illuminatedCurWord = {
    bg = "#322925",
    fg = "#F3E8E2"
  },
  illuminatedWord = {
    bg = "#322925",
    fg = "#F3E8E2"
  },
  lCursor = {
    bg = "#D9D2CB",
    fg = "#0A0B0F"
  },
  qfFileName = {
    fg = "#B07A68"
  },
  qfLineNr = {
    fg = "#ACA09A"
  }
}
