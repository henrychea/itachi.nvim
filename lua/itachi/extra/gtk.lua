--- GTK 3 / GTK 4 theme extra.
---
--- Both variants are layered over the built-in Adwaita theme: the generated CSS
--- imports Adwaita's stylesheet and only overrides named colors plus the widgets
--- where Adwaita hardcodes its own palette. `libadwaita.css` carries just the
--- color definitions, for `~/.config/gtk-4.0/gtk.css` (libadwaita apps ignore
--- the GTK theme setting).
local Util = require("itachi.util")

local M = {}

---@param c ColorScheme
local function values(c)
  local dark = c._style == "dark"
  local button_bg = dark and c.bg_highlight or c.bg_dark
  local surface = Util.blend(c.white, dark and 0.07 or 0.55, c.bg)
  return {
    dark = dark,
    name = dark and "Itachi-Dark" or "Itachi-Light",
    label = dark and "Dark" or "Light",
    adwaita = dark and "gtk-contained-dark.css" or "gtk-contained.css",
    default = dark and "Default-dark.css" or "Default-light.css",
    bg = c.bg,
    bg_dark = c.bg_dark,
    surface = surface,
    bg_highlight = c.bg_highlight,
    fg = c.fg,
    fg_dark = c.fg_dark,
    base = dark and c.bg_dark or surface,
    headerbar = dark and surface or c.bg_dark,
    headerbar_backdrop = c.bg,
    sidebar = c.bg_dark,
    card = surface,
    popover = surface,
    tooltip_bg = surface,
    button_bg = button_bg,
    button_hover = Util.blend(c.red, dark and 0.14 or 0.10, button_bg),
    button_active = Util.blend(c.red, dark and 0.24 or 0.16, button_bg),
    hover = c.bg_highlight,
    border = c.border,
    border_soft = Util.blend(c.border, dark and 0.5 or 0.55, c.bg),
    comment = c.comment,
    fg_gutter = c.fg_gutter,
    accent = c.red,
    accent_text = dark and c.red1 or c.red,
    accent_fg = c.white,
    selected_alt = dark and c.bg_visual or c.bg_search,
    link = dark and c.orange1 or c.red1,
    visited = dark and c.blue2 or c.magenta,
    negative = dark and c.red1 or c.red,
    neutral = c.orange,
    positive = dark and c.green1 or c.green,
    scrollbar = Util.blend(c.fg, dark and 0.22 or 0.25, c.bg),
    scrollbar_hover = Util.blend(c.fg, dark and 0.38 or 0.40, c.bg),
    shade = dark and "rgba(0, 0, 0, 0.36)" or "rgba(0, 0, 0, 0.08)",
  }
end

--- Named colors shared by GTK 3 and GTK 4.
---@param v table
---@return string
local function named_colors(v)
  local lines = {
    "@define-color theme_fg_color " .. v.fg .. ";",
    "@define-color theme_text_color " .. v.fg .. ";",
    "@define-color theme_bg_color " .. v.bg .. ";",
    "@define-color theme_base_color " .. v.base .. ";",
    "@define-color theme_selected_bg_color " .. v.accent .. ";",
    "@define-color theme_selected_fg_color " .. v.accent_fg .. ";",
    "@define-color insensitive_bg_color " .. v.surface .. ";",
    "@define-color insensitive_fg_color " .. v.comment .. ";",
    "@define-color insensitive_base_color " .. v.base .. ";",
    "@define-color insensitive_selected_bg_color " .. v.bg_highlight .. ";",
    "@define-color insensitive_selected_fg_color " .. v.comment .. ";",
    "@define-color theme_unfocused_fg_color " .. v.fg_dark .. ";",
    "@define-color theme_unfocused_text_color " .. v.fg_dark .. ";",
    "@define-color theme_unfocused_bg_color " .. v.bg .. ";",
    "@define-color theme_unfocused_base_color " .. v.base .. ";",
    "@define-color theme_unfocused_selected_bg_color " .. v.selected_alt .. ";",
    "@define-color theme_unfocused_selected_fg_color " .. v.fg .. ";",
    "@define-color unfocused_insensitive_color " .. v.fg_gutter .. ";",
    "@define-color borders " .. v.border .. ";",
    "@define-color unfocused_borders " .. v.border_soft .. ";",
    "@define-color warning_color " .. v.neutral .. ";",
    "@define-color error_color " .. v.negative .. ";",
    "@define-color success_color " .. v.positive .. ";",
    "@define-color content_view_bg " .. v.base .. ";",
    "@define-color text_view_bg " .. v.base .. ";",
    "@define-color wm_title " .. v.fg .. ";",
    "@define-color wm_unfocused_title " .. v.fg_dark .. ";",
    "@define-color wm_bg_a " .. v.headerbar .. ";",
    "@define-color wm_bg_b " .. v.bg .. ";",
    "@define-color wm_border " .. v.border .. ";",
    "@define-color wm_borders_edge " .. v.border_soft .. ";",
    "@define-color wm_button_active_color_a " .. v.button_active .. ";",
    "@define-color wm_button_active_color_b " .. v.button_active .. ";",
    "@define-color wm_button_active_color_c " .. v.button_active .. ";",
    "@define-color wm_button_hover_color_a " .. v.button_hover .. ";",
    "@define-color wm_button_hover_color_b " .. v.button_hover .. ";",
    "@define-color wm_highlight " .. v.bg_highlight .. ";",
    "@define-color wm_shadow " .. v.border .. ";",
    "",
    "/* libadwaita */",
    "@define-color accent_color " .. v.accent_text .. ";",
    "@define-color accent_bg_color " .. v.accent .. ";",
    "@define-color accent_fg_color " .. v.accent_fg .. ";",
    "@define-color destructive_color " .. v.negative .. ";",
    "@define-color destructive_bg_color " .. v.negative .. ";",
    "@define-color destructive_fg_color " .. v.accent_fg .. ";",
    "@define-color success_color " .. v.positive .. ";",
    "@define-color success_bg_color " .. v.positive .. ";",
    "@define-color success_fg_color " .. v.accent_fg .. ";",
    "@define-color warning_color " .. v.neutral .. ";",
    "@define-color warning_bg_color " .. v.neutral .. ";",
    "@define-color warning_fg_color " .. v.accent_fg .. ";",
    "@define-color error_color " .. v.negative .. ";",
    "@define-color error_bg_color " .. v.negative .. ";",
    "@define-color error_fg_color " .. v.accent_fg .. ";",
    "@define-color window_bg_color " .. v.bg .. ";",
    "@define-color window_fg_color " .. v.fg .. ";",
    "@define-color view_bg_color " .. v.base .. ";",
    "@define-color view_fg_color " .. v.fg .. ";",
    "@define-color headerbar_bg_color " .. v.headerbar .. ";",
    "@define-color headerbar_fg_color " .. v.fg .. ";",
    "@define-color headerbar_border_color " .. v.border .. ";",
    "@define-color headerbar_backdrop_color " .. v.bg .. ";",
    "@define-color headerbar_shade_color " .. v.shade .. ";",
    "@define-color headerbar_darker_shade_color " .. v.shade .. ";",
    "@define-color sidebar_bg_color " .. v.sidebar .. ";",
    "@define-color sidebar_fg_color " .. v.fg .. ";",
    "@define-color sidebar_backdrop_color " .. v.bg .. ";",
    "@define-color sidebar_shade_color " .. v.shade .. ";",
    "@define-color secondary_sidebar_bg_color " .. v.sidebar .. ";",
    "@define-color secondary_sidebar_fg_color " .. v.fg .. ";",
    "@define-color secondary_sidebar_backdrop_color " .. v.bg .. ";",
    "@define-color secondary_sidebar_shade_color " .. v.shade .. ";",
    "@define-color card_bg_color " .. v.card .. ";",
    "@define-color card_fg_color " .. v.fg .. ";",
    "@define-color card_shade_color " .. v.shade .. ";",
    "@define-color dialog_bg_color " .. v.popover .. ";",
    "@define-color dialog_fg_color " .. v.fg .. ";",
    "@define-color popover_bg_color " .. v.popover .. ";",
    "@define-color popover_fg_color " .. v.fg .. ";",
    "@define-color popover_shade_color " .. v.shade .. ";",
    "@define-color thumbnail_bg_color " .. v.bg_highlight .. ";",
    "@define-color thumbnail_fg_color " .. v.fg .. ";",
    "@define-color shade_color " .. v.shade .. ";",
    "@define-color scrollbar_outline_color " .. v.border .. ";",
  }
  return table.concat(lines, "\n")
end

local GTK3 = [=[/* Itachi ${label} for GTK 3 — generated by itachi.nvim. Do not edit. */
@import url("resource:///org/gtk/libgtk/theme/Adwaita/${adwaita}");

${colors}

.background {
  background-color: @theme_bg_color;
  color: @theme_fg_color;
}

.background:backdrop {
  background-color: @theme_unfocused_bg_color;
  color: @theme_unfocused_fg_color;
}

.view,
iconview,
textview text {
  background-color: @theme_base_color;
  color: @theme_text_color;
}

.view:selected,
.view:selected:focus,
iconview:selected,
textview text:selected,
treeview.view:selected,
row:selected,
row:selected:focus,
list row:selected,
listbox row:selected,
.list-row:selected {
  background-image: none;
  background-color: @theme_selected_bg_color;
  color: @theme_selected_fg_color;
}

list,
listbox,
.list {
  background-color: @theme_base_color;
  color: @theme_text_color;
}

headerbar,
.titlebar {
  background-image: none;
  background-color: ${headerbar};
  border-color: @borders;
  box-shadow: none;
  color: @theme_fg_color;
  text-shadow: none;
}

headerbar:backdrop,
.titlebar:backdrop {
  background-color: ${headerbar_backdrop};
  color: @theme_unfocused_fg_color;
}

headerbar button,
.titlebar button {
  background-image: none;
  background-color: transparent;
  border-color: transparent;
  box-shadow: none;
}

button {
  background-image: none;
  background-color: ${button_bg};
  border-color: @borders;
  box-shadow: none;
  color: @theme_fg_color;
  text-shadow: none;
}

button:hover {
  background-color: ${button_hover};
}

button:active,
button:checked {
  background-color: ${button_active};
  color: @theme_fg_color;
}

button.flat,
button.flat:hover,
button.flat:active {
  background-color: transparent;
  border-color: transparent;
}

button.suggested-action,
button.suggested-action:hover,
button.suggested-action:active,
button.suggested-action:checked,
button.suggested-action:backdrop {
  background-image: none;
  background-color: @theme_selected_bg_color;
  border-color: @theme_selected_bg_color;
  color: @theme_selected_fg_color;
  text-shadow: none;
}

button.suggested-action.flat {
  background-color: transparent;
  color: @theme_selected_bg_color;
}

button.destructive-action,
button.destructive-action:hover,
button.destructive-action:active,
button.destructive-action:checked,
button.destructive-action:backdrop {
  background-image: none;
  background-color: @error_color;
  border-color: @error_color;
  color: @theme_selected_fg_color;
  text-shadow: none;
}

button.destructive-action.flat {
  background-color: transparent;
  color: @error_color;
}

entry,
spinbutton {
  background-image: none;
  background-color: @theme_base_color;
  border-color: @borders;
  color: @theme_text_color;
}

entry:focus,
spinbutton:focus {
  border-color: @theme_selected_bg_color;
}

menu,
.menu,
.context-menu,
popover.background,
popover {
  background-color: ${popover};
  border-color: @borders;
  color: @theme_fg_color;
}

menuitem:hover,
menu menuitem:hover {
  background-color: @theme_selected_bg_color;
  color: @theme_selected_fg_color;
}

tooltip,
tooltip.background {
  background-color: ${tooltip_bg};
  border: 1px solid @borders;
  color: @theme_fg_color;
  text-shadow: none;
}

notebook > header {
  background-color: @theme_bg_color;
  border-color: @borders;
}

notebook > header tab:checked {
  background-color: @theme_base_color;
}

treeview.view:hover,
row:hover {
  background-color: ${hover};
}

.sidebar,
.sidebar list,
placessidebar,
.navigation-sidebar {
  background-color: ${sidebar};
}

scrollbar slider {
  background-color: ${scrollbar};
}

scrollbar slider:hover {
  background-color: ${scrollbar_hover};
}

switch:checked,
scale highlight,
progressbar progress,
levelbar block.filled {
  background-image: none;
  border-color: @theme_selected_bg_color;
  background-color: @theme_selected_bg_color;
}

switch:checked slider,
switch:checked:hover slider {
  background-image: none;
  background-color: @theme_selected_fg_color;
  border-color: @theme_selected_bg_color;
  box-shadow: none;
}

check:checked,
check:indeterminate,
radio:checked,
radio:indeterminate,
checkbutton check:checked,
radiobutton radio:checked {
  background-image: none;
  background-color: @theme_selected_bg_color;
  border-color: @theme_selected_bg_color;
  color: @theme_selected_fg_color;
}

selection {
  background-color: @theme_selected_bg_color;
  color: @theme_selected_fg_color;
}

separator {
  background-color: @borders;
}

link,
button.link,
*:link {
  color: ${link};
}

*:visited {
  color: ${visited};
}
]=]

local GTK4 = [=[/* Itachi ${label} for GTK 4 — generated by itachi.nvim. Do not edit. */
@import url("resource:///org/gtk/libgtk/theme/Default/${default}");

${colors}

window,
.background {
  background-color: @window_bg_color;
  color: @window_fg_color;
}

window:backdrop,
.background:backdrop {
  background-color: @window_bg_color;
  color: @theme_unfocused_fg_color;
}

.view,
iconview,
textview > text {
  background-color: @view_bg_color;
  color: @view_fg_color;
}

.view:selected,
.view:selected:focus,
iconview:selected,
textview > text > selection,
row:selected,
listview > row:selected {
  background-color: @theme_selected_bg_color;
  color: @theme_selected_fg_color;
}

headerbar,
.titlebar {
  background-image: none;
  background-color: @headerbar_bg_color;
  border-color: @headerbar_border_color;
  box-shadow: none;
  color: @headerbar_fg_color;
  text-shadow: none;
}

headerbar:backdrop,
.titlebar:backdrop {
  background-color: @headerbar_backdrop_color;
  color: @theme_unfocused_fg_color;
}

headerbar button,
.titlebar button {
  background-image: none;
  background-color: transparent;
  border-color: transparent;
  box-shadow: none;
}

button {
  background-image: none;
  background-color: ${button_bg};
  border-color: @borders;
  box-shadow: none;
  color: @window_fg_color;
  text-shadow: none;
}

button:hover {
  background-color: ${button_hover};
}

button:active,
button:checked {
  background-color: ${button_active};
  color: @window_fg_color;
}

button.flat,
button.flat:hover,
button.flat:active {
  background-color: transparent;
  border-color: transparent;
}

button.suggested-action,
button.suggested-action:hover,
button.suggested-action:active,
button.suggested-action:checked,
button.suggested-action:backdrop {
  background-image: none;
  background-color: @theme_selected_bg_color;
  border-color: @theme_selected_bg_color;
  color: @theme_selected_fg_color;
  text-shadow: none;
}

button.suggested-action.flat {
  background-color: transparent;
  color: @theme_selected_bg_color;
}

button.destructive-action,
button.destructive-action:hover,
button.destructive-action:active,
button.destructive-action:checked,
button.destructive-action:backdrop {
  background-image: none;
  background-color: @error_color;
  border-color: @error_color;
  color: @theme_selected_fg_color;
  text-shadow: none;
}

button.destructive-action.flat {
  background-color: transparent;
  color: @error_color;
}

entry,
spinbutton {
  background-image: none;
  background-color: @view_bg_color;
  border-color: @borders;
  color: @view_fg_color;
}

entry:focus-within,
spinbutton:focus-within {
  border-color: @theme_selected_bg_color;
}

popover > contents,
popover.background > contents,
menu,
.menu {
  background-color: @popover_bg_color;
  border-color: @borders;
  color: @popover_fg_color;
}

menuitem:hover,
popover modelbutton:hover,
modelbutton:hover {
  background-color: @theme_selected_bg_color;
  color: @theme_selected_fg_color;
}

tooltip {
  background-color: ${tooltip_bg};
  border: 1px solid @borders;
  color: @window_fg_color;
  text-shadow: none;
}

notebook > header {
  background-color: @window_bg_color;
  border-color: @borders;
}

notebook > header tab:checked {
  background-color: @view_bg_color;
}

row:hover,
listview > row:hover {
  background-color: ${hover};
}

.navigation-sidebar,
.sidebar,
placessidebar {
  background-color: @sidebar_bg_color;
}

scrollbar slider {
  background-color: ${scrollbar};
}

scrollbar slider:hover {
  background-color: ${scrollbar_hover};
}

switch:checked,
scale > trough > highlight,
progressbar > trough > progress,
levelbar block.filled {
  background-image: none;
  border-color: @theme_selected_bg_color;
  background-color: @theme_selected_bg_color;
}

switch:checked > slider,
switch:checked:hover > slider {
  background-image: none;
  background-color: @theme_selected_fg_color;
  border-color: @theme_selected_bg_color;
  box-shadow: none;
}

check:checked,
check:indeterminate,
radio:checked,
radio:indeterminate,
checkbutton check:checked,
checkbutton radio:checked {
  background-image: none;
  background-color: @theme_selected_bg_color;
  border-color: @theme_selected_bg_color;
  color: @theme_selected_fg_color;
}

selection {
  background-color: @theme_selected_bg_color;
  color: @theme_selected_fg_color;
}

separator,
.separator {
  background-color: @borders;
}

link,
button.link,
*:link {
  color: ${link};
}

*:visited {
  color: ${visited};
}
]=]

local LIBADWAITA = [=[/* Itachi ${label} color overrides for libadwaita — generated by itachi.nvim.
 * Install as ~/.config/gtk-4.0/gtk.css or import it from that file. */
${colors}

window,
.background {
  background-color: @window_bg_color;
  color: @window_fg_color;
}

headerbar,
.titlebar {
  background-image: none;
  background-color: @headerbar_bg_color;
  box-shadow: none;
  color: @headerbar_fg_color;
}

.navigation-sidebar,
.sidebar,
placessidebar {
  background-color: @sidebar_bg_color;
}

popover > contents {
  background-color: @popover_bg_color;
  color: @popover_fg_color;
}

tooltip {
  background-color: ${tooltip_bg};
  border: 1px solid @borders;
  color: @window_fg_color;
}

entry,
spinbutton,
.view,
iconview,
textview > text,
list,
listbox,
.list,
row {
  background-image: none;
  background-color: @view_bg_color;
  color: @view_fg_color;
  border-color: @borders;
}

row:selected,
listview > row:selected,
.view:selected,
textview > text > selection {
  background-image: none;
  background-color: @theme_selected_bg_color;
  color: @theme_selected_fg_color;
}

button.flat {
  background-color: transparent;
  color: @window_fg_color;
}

button.suggested-action {
  background-image: none;
  background-color: @accent_bg_color;
  border-color: @accent_bg_color;
  color: @accent_fg_color;
}

switch:checked {
  background-image: none;
  border-color: @accent_bg_color;
  background-color: @accent_bg_color;
}

switch:checked > slider {
  background-image: none;
  background-color: @accent_fg_color;
  border-color: @accent_bg_color;
}

check:checked,
radio:checked {
  background-image: none;
  background-color: @accent_bg_color;
  border-color: @accent_bg_color;
  color: @accent_fg_color;
}

progressbar > trough > progress,
scale > trough > highlight {
  background-image: none;
  background-color: @accent_bg_color;
  border-color: @accent_bg_color;
}
]=]

---@param template string
---@param v table
---@return string
local function render(template, v)
  return Util.template(template, v)
end

---@param v table
---@return string
local function index(v)
  return table.concat({
    "[Desktop Entry]",
    "Type=X-GNOME-Metatheme",
    "Name=" .. v.name,
    "Comment=Itachi " .. v.label .. " — warm ash and crimson",
    "Encoding=UTF-8",
    "",
    "[X-GNOME-Metatheme]",
    "GtkTheme=" .. v.name,
    "IconTheme=breeze",
    "CursorTheme=breeze_cursors",
    "",
  }, "\n")
end

---@param colors ColorScheme
---@return table<string, string>
function M.generate(colors)
  local v = values(colors)
  v.colors = named_colors(v)
  local files = {
    [v.name .. "/index.theme"] = index(v),
    [v.name .. "/gtk-3.0/gtk.css"] = render(GTK3, v),
    [v.name .. "/gtk-4.0/gtk.css"] = render(GTK4, v),
    [v.name .. "/gtk-4.0/libadwaita.css"] = render(LIBADWAITA, v),
  }
  return files
end

return M
