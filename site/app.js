(function () {
  var P = window.ITACHI_PALETTE;
  var REPO = "https://github.com/henrychea/itachi.nvim";
  var RAW = "https://raw.githubusercontent.com/henrychea/itachi.nvim/main/extras/";
  var root = document.documentElement;
  var $ = function (id) { return document.getElementById(id); };
  var reduce = matchMedia("(prefers-reduced-motion: reduce)");
  var wss = [].slice.call(document.querySelectorAll(".ws"));
  var cur = 0;
  var theme = "dark";
  var vars = [];

  function store(k, v) { try { if (v === undefined) return localStorage.getItem(k); localStorage.setItem(k, v); } catch (e) {} return null; }

  function applyTheme(t) {
    var d = P[t];
    theme = t;
    var set = function (k, v) { var n = "--" + k.replace(/_/g, "-"); root.style.setProperty(n, v); };
    Object.keys(d.palette).forEach(function (k) {
      if (k === "git") Object.keys(d.palette.git).forEach(function (g) { set("git_" + g, d.palette.git[g]); });
      else set(k, d.palette[k]);
    });
    Object.keys(d.terminal).forEach(function (k) { set("t_" + k, d.terminal[k]); });
    root.dataset.theme = t;
    $("themeBtn").setAttribute("aria-checked", t === "dark");
    $("themeBtn").setAttribute("aria-label", t === "dark" ? "Dark theme, switch to light" : "Light theme, switch to dark");
    $("themeLbl").textContent = t === "dark" ? "Dark" : "Light";
    $("themeIcon").textContent = t === "dark" ? "●" : "○";
    renderPalette();
    renderInstall();
    if (wss.length && document.querySelector(".chips")) refreshChips();
  }

  function setTheme(t, persist) {
    if (persist) store("itachi-theme", t);
    if (reduce.matches) return applyTheme(t);
    if (document.startViewTransition) return document.startViewTransition(function () { applyTheme(t); });
    root.classList.add("theming");
    applyTheme(t);
    setTimeout(function () { root.classList.remove("theming"); }, 500);
  }

  function renderPalette() {
    var p = P[theme].palette, g = $("grid"), html = "";
    var keys = Object.keys(p).filter(function (k) { return k !== "git"; });
    Object.keys(p.git).forEach(function (k) { keys.push("git." + k); });
    keys.forEach(function (k) {
      var hex = k.indexOf("git.") === 0 ? p.git[k.slice(4)] : p[k];
      html += '<button class="sw" data-hex="' + hex + '" aria-label="Copy ' + k + ' ' + hex + '"><i style="background:' + hex + '"></i><span><b>' + k + "</b>" + hex + "</span></button>";
    });
    g.innerHTML = html;
  }

  function toast(m) {
    var t = $("toast");
    t.textContent = m;
    t.classList.add("show");
    clearTimeout(toast.h);
    toast.h = setTimeout(function () { t.classList.remove("show"); }, 1400);
  }

  function copy(text, label) {
    var done = function () { toast("Copied " + label); };
    if (navigator.clipboard && navigator.clipboard.writeText) navigator.clipboard.writeText(text).then(done, fallback);
    else fallback();
    function fallback() {
      var a = document.createElement("textarea");
      a.value = text;
      document.body.appendChild(a);
      a.select();
      try { document.execCommand("copy"); done(); } catch (e) { toast("Copy failed"); }
      a.remove();
    }
  }

  function renderInstall() {
    wss.forEach(function (w) {
      var f = w.querySelector(".foot");
      var path = w.dataset.install, code, url, what;
      if (path) {
        path = "extras/" + path.replace("{s}", theme);
        code = path;
        url = RAW + path.slice(7);
        what = "raw URL";
      } else {
        code = '{ "henrychea/itachi.nvim" }';
        url = REPO;
        what = "repo URL";
      }
      if (!f) {
        f = document.createElement("div");
        f.className = "foot";
        w.firstElementChild.appendChild(f);
        f.addEventListener("click", function (e) {
          if (e.target.tagName === "BUTTON") copy(f.dataset.url, f.dataset.what);
        });
      }
      f.dataset.url = url;
      f.dataset.what = what;
      f.innerHTML = '<span>Install:</span> <code>' + code + '</code> <button type="button" aria-label="Copy ' + what + ' for ' + w.dataset.title + '">Copy ' + what + "</button>";
    });
  }

  var TOOLS = ["alacritty","btop","claude_code","codex","delta","eza","fish","foot","fuzzel","fzf","ghostty","helix","hyprland","kitty","lazygit","opencode","orca","tmux","wezterm","yazi","zellij"];

  function buildNvim() {
    var L = [
      ['<span class="k">local</span> <span class="t">Util</span> <span class="o">=</span> <span class="f">require</span>(<span class="s">"itachi.util"</span>)', "", ""],
      ['<span class="k">local</span> <span class="t">M</span> <span class="o">=</span> {}', "", ""],
      ['', "", ""],
      ['<span class="c">-- apply highlights for the resolved style</span>', "", ""],
      ['<span class="k">function</span> <span class="t">M</span>.<span class="f">setup</span>(<span class="p">opts</span>)', "+", ""],
      ['  <span class="k">local</span> colors <span class="o">=</span> <span class="f">require</span>(<span class="s">"itachi.colors"</span>).<span class="f">setup</span>(opts)', "+", ""],
      ['  <span class="k">for</span> name, hl <span class="k">in</span> <span class="f">pairs</span>(groups) <span class="k">do</span>', "~", ""],
      ['    vim.api.<span class="f">nvim_set_hl</span>(<span class="n">0</span>, name, hl)', "", '<span class="dg fg-red1">● E: undefined field `nvim_set_hll`</span>'],
      ['  <span class="k">end</span>', "", ""],
      ['  <span class="k">if</span> opts.transparent <span class="k">then</span>', "+", '<span class="dg fg-or">▲ W: unused local `ns`</span>'],
      ['    colors.bg <span class="o">=</span> <span class="s">"NONE"</span> <span class="c">-- 0x0A</span>', "", '<span class="dg fg-cy">◆ H: prefer vim.o</span>'],
      ['  <span class="k">end</span>', "", ""],
      ['  vim.g.colors_name <span class="o">=</span> <span class="s">"itachi"</span>', "", '<span class="dg fg-bl2">● I: 2 returns</span>'],
      ['  <span class="k">return</span> colors, <span class="n">true</span>', "", ""],
      ['<span class="k">end</span>', "", ""],
      ['', "", ""],
      ['<span class="k">function</span> <span class="t">M</span>.<span class="f">is_dark</span>()', "", ""],
      ['  <span class="k">local</span> bg <span class="o">=</span> vim.o.background', "", ""],
      ['  <span class="k">return</span> bg <span class="o">==</span> <span class="s">"dark"</span> <span class="k">or</span> bg <span class="o">==</span> <span class="s">""</span>', "", ""],
      ['<span class="k">end</span>', "", ""],
      ['', "", ""],
      ['<span class="c">-- every extra reads the same palette</span>', "", ""],
      ['<span class="k">local</span> <span class="k">function</span> <span class="f">watch</span>(<span class="p">interval</span>)', "", ""],
      ['  <span class="k">local</span> timer <span class="o">=</span> vim.uv.<span class="f">new_timer</span>()', "", ""],
      ['  timer:<span class="f">start</span>(<span class="n">0</span>, interval <span class="o">or</span> <span class="n">5000</span>, vim.<span class="f">schedule_wrap</span>(<span class="k">function</span>()', "", ""],
      ['    <span class="k">if</span> <span class="t">M</span>.<span class="f">is_dark</span>() <span class="o">~=</span> last <span class="k">then</span> <span class="f">reload</span>() <span class="k">end</span>', "", ""],
      ['  <span class="k">end</span>))', "", ""],
      ['<span class="k">end</span>', "", ""],
      ['', "", ""],
      ['<span class="k">return</span> <span class="t">M</span>', "", ""]
    ];
    var L2 = [
      ['<span class="fg-or1 b"># itachi.nvim</span>'], [''],
      ['A dark Neovim colorscheme inspired'], ['by Itachi Uchiha.'], [''],
      ['<span class="fg-or1 b">## Install</span>'], [''],
      ['<span class="fg-com">```lua</span>'],
      ['<span class="k">{</span> <span class="s">"henrychea/itachi.nvim"</span> <span class="k">}</span>'],
      ['<span class="fg-com">```</span>'], [''],
      ['<span class="fg-or1 b">## Features</span>'], [''],
      ['<span class="fg-bl2">-</span> dark and light'], ['<span class="fg-bl2">-</span> 45+ extras'], ['<span class="fg-bl2">-</span> <span class="fg-gr1">lualine</span> theme']
    ];
    var sign = { "+": '<span class="fg-gr1">▎</span>', "~": '<span class="fg-ye">▎</span>', "": "" };
    var out = "";
    L.forEach(function (r, i) {
      var c = i === 6 ? " cur" : "";
      out += '<span class="ln' + c + '">' + (i + 1) + '</span><span class="sg' + c + '">' + sign[r[1]] + '</span><span class="cl' + c + '">' + r[0] + r[2] + "</span>";
    });
    for (var i = L.length; i < 70; i++) out += '<span class="ln"></span><span class="sg"></span><span class="cl fg-gut">~</span>';
    $("nvbuf").innerHTML = out;
    out = "";
    L2.forEach(function (r, i) { out += '<span class="ln">' + (i + 1) + '</span><span class="sg"></span><span class="cl">' + r[0] + "</span>"; });
    for (var j = L2.length; j < 70; j++) out += '<span class="ln"></span><span class="sg"></span><span class="cl fg-gut">~</span>';
    $("nvbuf2").innerHTML = out;
  }

  function buildLazygit() {
    var f = [["M", "lua/itachi/palette_docs.lua", 1], ["A", "site/index.html"], ["A", "site/style.css"], ["A", "site/app.js"], ["??", "site/palette.js"], ["M", "README.md"], ["M", "AGENTS.md"], ["??", ".github/workflows/pages.yml"]];
    $("lgf").innerHTML = f.map(function (r) { return '<div class="' + (r[2] ? "sel" : "") + '"><span class="fg-' + (r[0] === "A" ? "gr1" : "red1") + '">' + r[0] + '</span> <span class="fg-' + (r[0] === "A" ? "gr1" : "red1") + '">' + r[1] + "</span></div>"; }).join("");
    $("lgb").innerHTML = '<div class="fg-gr1">* main</div>' + ["site-preview", "hyprland-extra", "plasma-pack", "codex-extra", "release-1.1.0"].map(function (b) { return "<div>" + b + "</div>"; }).join("");
    var c = [["1c3d667", "Add Orca and Codex CLI extras"], ["2e2ab57", "Finalize 1.1.0 changelog"], ["9714b09", "Add Hyprland extra and fix colors"], ["8624a52", "Release 1.1.0"], ["b9b6de5", "Add KDE Plasma 6 theme pack"], ["a41f0c2", "Add fuzzel extra"], ["77d2e19", "Add omp extra"], ["3b9c8a4", "Add gtk theme pack"], ["e0517fd", "Fix tmux status colors"], ["5c6a2b8", "Initial light palette"]];
    $("lgc").innerHTML = c.map(function (r, i) { return '<div class="' + (i === 0 ? "sel" : "") + '"><span class="fg-ye">' + r[0] + '</span> <span class="fg-gr1">●</span> ' + r[1] + "</div>"; }).join("");
    var d = ['<span class="fg-bl2">diff --git a/lua/itachi/palette_docs.lua</span>', '<span class="fg-bl2">@@ -108,14 +108,18 @@ function M.generate()</span>', "  local light_md = M.generate_style(\"light\")", "", '<span class="fg-red1">-  local json = vim.json.encode({</span>', '<span class="fg-red1">-    dark = { style = "dark", palette = dark },</span>', '<span class="fg-gr1">+  local json = vim.json.encode({</span>', '<span class="fg-gr1">+    dark = style_data("dark"),</span>', '<span class="fg-gr1">+    light = style_data("light"),</span>', "   })", "", '<span class="fg-gr1">+  Util.write("site/palette.js",</span>', '<span class="fg-gr1">+    "window.ITACHI_PALETTE = " .. json .. ";\\n")</span>', "   Util.write(\"docs/palette.json\", json .. \"\\n\")", " end", "", '<span class="fg-bl2">@@ -131,3 +135,9 @@</span>', " return M", "", '<span class="fg-bl2">diff --git a/docs/palette.json</span>', '<span class="fg-bl2">@@ -1 +1 @@</span>', '<span class="fg-red1">-{"light":{"style":"light","accents":[</span>', '<span class="fg-gr1">+{"light":{"terminal":{"red":"#B02035"},</span>', "", '<span class="fg-bl2">diff --git a/README.md</span>', '<span class="fg-bl2">@@ -4,6 +4,8 @@</span>', " for long coding sessions.", '<span class="fg-gr1">+</span>', '<span class="fg-gr1">+**Website:** https://henrychea.github.io/itachi.nvim/</span>', " ## Features", "", '<span class="fg-bl2">diff --git a/AGENTS.md</span>', '<span class="fg-bl2">@@ -78,3 +78,3 @@</span>', '<span class="fg-red1">-- **No CI, no linters** configured</span>', '<span class="fg-gr1">+- **CI**: only pages.yml</span>'];
    $("lgd").innerHTML = d.map(function (l) { return "<div>" + l + "</div>"; }).join("");
  }

  function buildBtop() {
    var cores = "";
    [62, 34, 88, 47, 71, 22, 55, 93, 18, 40, 66, 29].forEach(function (v, i) { cores += '<div class="meter">C' + i + ' <u style="--v:' + v + '%"></u><span>' + v + "%</span></div>"; });
    $("cores").innerHTML = cores;
    var p = [[4021, "nvim", 14.2, "182M"], [1337, "Hyprland", 6.1, "301M"], [2210, "claude", 3.4, "412M"], [3340, "orca", 3.1, "684M"], [981, "pipewire", 0.8, "28M"], [2877, "firefox", 7.9, "1.2G"], [3102, "kitty", 1.2, "96M"], [1544, "waybar", 0.9, "74M"], [731, "NetworkManager", 0.3, "22M"], [2491, "node", 2.2, "148M"], [1102, "dunst", 0.1, "11M"], [1980, "fish", 0.1, "14M"], [3511, "btop", 1.6, "21M"], [802, "systemd-logind", 0.0, "9M"]];
    $("pt").innerHTML = "<tr><th>PID</th><th>Program</th><th>CPU%</th><th>Mem</th></tr>" + p.map(function (r, i) {
      return '<tr class="' + (i === 0 ? "sel" : "") + '"><td>' + r[0] + "</td><td>" + r[1] + '</td><td class="' + (r[2] > 10 ? "fg-or" : r[2] > 3 ? "fg-ye" : "fg-gr1") + '">' + r[2].toFixed(1) + "</td><td>" + r[3] + "</td></tr>";
    }).join("");
  }

  function buildSpark() {
    [].forEach.call(document.querySelectorAll("[data-spark]"), function (e) {
      e.innerHTML = e.dataset.spark.split(",").map(function (v) { return '<i style="height:' + v + '%"></i>'; }).join("");
    });
  }

  function fillLogs() {
    [].forEach.call(document.querySelectorAll("[data-fill]"), function (e) {
      var ai = e.dataset.fill === "ai", h = "";
      for (var i = 0; i < 40; i++) {
        var t = TOOLS[(i * 4) % TOOLS.length], v = i < 21 ? "dark" : "light";
        h += ai
          ? '<div class="fg-dim">  ⎿ <span class="fg-gr1">[write]</span> extras/' + t + "/itachi_" + v + "</div>"
          : '<div class="fg-dim"><span class="fg-gr1">[write]</span> extras/' + t + "/itachi_" + v + "</div>";
      }
      e.insertAdjacentHTML("afterbegin", h);
    });
  }

  var SIDE = {
    nvim: { t: "Colorscheme applied", n: "itachi 1.1.0", d: "dark · treesitter · LSP semantic tokens", k: ["red", "orange1", "blue2", "green1", "yellow", "comment"], c: "nvim --headless\n<span class='fg-gr1'>✓</span> groups: 412\n<span class='fg-gr1'>✓</span> terminal colors: 16\n<span class='fg-ye'>!</span> lualine: <span class='fg-gr1'>itachi</span>\n<span class='fg-red b'>❯</span> <span class='fg-dim'>:checkhealth</span>" },
    shell: { t: "eza + fish", n: "Prompt colors applied", d: "ANSI 16 from the terminal palette", k: ["red", "green", "yellow", "blue", "magenta", "cyan"], c: "<span class='fg-red b'>❯</span> fastfetch\n<span class='fg-or1'>os</span>     Arch Linux\n<span class='fg-or1'>wm</span>     Hyprland\n<span class='fg-or1'>theme</span>  Itachi Dark\n<span class='fg-or1'>shell</span>  fish 4.0" },
    lazygit: { t: "2 files staged", n: "Unstaged diff selected", d: "active border: orange · inactive: border_highlight", k: ["orange", "border_highlight", "bg_visual", "red1", "green1"], c: "<span class='fg-red b'>❯</span> git diff --stat\n site/app.js     <span class='fg-gr1'>+212</span>\n site/style.css  <span class='fg-gr1'>+160</span>\n README.md       <span class='fg-gr1'>+3</span> <span class='fg-red1'>-0</span>\n 3 files changed" },
    btop: { t: "CPU 62% · MEM 58%", n: "All cores healthy", d: "gradient: green → yellow → red", k: ["green", "yellow", "red", "orange1", "bg_highlight"], c: "<span class='fg-red b'>❯</span> sensors\n<span class='fg-or1'>Package</span>  <span class='fg-ye'>+54.0°C</span>\n<span class='fg-or1'>Core 0</span>   <span class='fg-gr1'>+48.0°C</span>\n<span class='fg-or1'>Core 1</span>   <span class='fg-gr1'>+50.0°C</span>\n<span class='fg-or1'>fan1</span>     <span class='fg-dim'>1800 RPM</span>" },
    claude: { t: "Claude Code", n: "Edit awaiting approval", d: "claude · orange, permission · border_highlight", k: ["orange", "orange1", "border_highlight", "blue", "git.add", "git.delete"], c: "<span class='fg-red b'>❯</span> claude --version\n<span class='fg-or1'>2.1.0</span> (Claude Code)\n<span class='fg-red b'>❯</span> ls ~/.claude/themes\n<span class='fg-gr1'>itachi_dark.json</span>\n<span class='fg-gr1'>itachi_light.json</span>" },
    codex: { t: "Codex CLI", n: "tmTheme loaded", d: "syntax from Sublime scopes", k: ["red", "blue2", "green1", "orange", "yellow", "comment"], c: "<span class='fg-red b'>❯</span> ls $CODEX_HOME/themes\n<span class='fg-gr1'>itachi_dark.tmTheme</span>\n<span class='fg-gr1'>itachi_light.tmTheme</span>\n<span class='fg-red b'>❯</span> codex /theme\n<span class='fg-or1'>›</span> itachi_dark" },
    opencode: { t: "opencode", n: "Theme: itachi", d: "primary blue · accent orange · error red1", k: ["blue", "orange", "red1", "yellow", "green", "blue2"], c: "<span class='fg-red b'>❯</span> opencode --theme itachi\n<span class='fg-gr1'>✓</span> theme loaded\n<span class='fg-dim'>~/.config/opencode/themes</span>\n<span class='fg-gr1'>itachi_dark.json</span>\n<span class='fg-gr1'>itachi_light.json</span>" },
    orca: { t: "Orca plugin", n: "Itachi Dark / Light", d: "Settings → Appearance", k: ["red", "bg_dark", "bg_visual", "border", "white"], c: "<span class='fg-red b'>❯</span> orca plugin install extras/orca\n<span class='fg-gr1'>✓</span> itachi-theme 1.1.0\n<span class='fg-gr1'>✓</span> 2 themes\n<span class='fg-gr1'>✓</span> 2 terminal themes" }
  };

  function chipsFor(keys) {
    var p = P[theme].palette;
    return keys.map(function (k) {
      var hex = k.indexOf("git.") === 0 ? p.git[k.slice(4)] : p[k];
      return '<button type="button" class="sw" data-hex="' + hex + '" aria-label="Copy ' + k + " " + hex + '"><i style="background:' + hex + '"></i><span>' + k + "</span></button>";
    }).join("");
  }

  function addCols() {
    wss.forEach(function (w) {
      var d = SIDE[w.dataset.app];
      w.querySelector(".col").innerHTML =
        '<div class="win info"><div class="body" role="group" aria-label="' + d.t + ' details"><h3>' + d.t + '</h3><div class="note"><b>' + d.n + "</b><small>" + d.d + '</small></div><div class="chips" data-keys="' + d.k.join(",") + '">' + chipsFor(d.k) + '</div><button type="button" class="all" data-open-pal>All colors ◧</button></div></div>' +
        '<div class="win side"><div class="body" role="group" aria-label="Side terminal mockup"><pre class="pad cap">' + d.c + "</pre></div></div>";
    });
  }

  function refreshChips() {
    [].forEach.call(document.querySelectorAll(".chips"), function (c) { c.innerHTML = chipsFor(c.dataset.keys.split(",")); });
  }

  function go(i, focusDot) {
    i = (i + wss.length) % wss.length;
    cur = i;
    $("track").style.transform = "translateX(-" + i * 100 + "%)";
    wss.forEach(function (w, j) {
      var on = j === i;
      w.classList.toggle("active", on);
      w.setAttribute("aria-hidden", !on);
      if (on) w.removeAttribute("inert"); else w.setAttribute("inert", "");
    });
    [].forEach.call($("dots").children, function (d, j) {
      d.setAttribute("aria-selected", j === i);
      d.tabIndex = j === i ? 0 : -1;
      if (j === i && focusDot) d.focus();
    });
    $("title").innerHTML = "<b>" + (i + 1) + "</b> · " + wss[i].dataset.title;
  }

  function buildDots() {
    wss.forEach(function (w, i) {
      var b = document.createElement("button");
      b.className = "dot";
      b.type = "button";
      b.setAttribute("role", "tab");
      b.setAttribute("aria-label", "Workspace " + (i + 1) + ": " + w.dataset.title);
      b.textContent = i + 1;
      b.addEventListener("click", function () { go(i); });
      $("dots").appendChild(b);
      w.setAttribute("role", "tabpanel");
      w.setAttribute("aria-label", w.dataset.title);
    });
    $("dots").addEventListener("keydown", function (e) {
      if (e.key === "ArrowRight" || e.key === "ArrowLeft") {
        e.preventDefault();
        e.stopPropagation();
        go(cur + (e.key === "ArrowRight" ? 1 : -1), true);
      }
    });
  }

  var lsel = 0, lopen = false, lfocus = null;
  function renderLauncher() {
    var q = $("lq").value.toLowerCase().trim();
    var items = [];
    wss.forEach(function (w, i) { if (!q || w.dataset.title.toLowerCase().indexOf(q) > -1) items.push(i); });
    lsel = Math.min(lsel, Math.max(items.length - 1, 0));
    $("ll").innerHTML = items.length ? items.map(function (i, k) {
      return '<li role="presentation"><button type="button" role="option" data-i="' + i + '" aria-selected="' + (k === lsel) + '">' + wss[i].dataset.title + "<small>" + (i + 1) + "</small></button></li>";
    }).join("") : '<li class="empty">No match</li>';
    return items;
  }
  function openLauncher() {
    lfocus = document.activeElement;
    lopen = true;
    $("launch").classList.add("open");
    $("lq").value = "";
    lsel = 0;
    renderLauncher();
    $("lq").focus();
  }
  function closeLauncher() {
    lopen = false;
    $("launch").classList.remove("open");
    if (lfocus && lfocus.focus) lfocus.focus();
  }
  function pick(i) { closeLauncher(); go(i); }

  function clock() {
    var d = new Date();
    $("clock").textContent = ("0" + d.getHours()).slice(-2) + ":" + ("0" + d.getMinutes()).slice(-2);
  }

  addCols();
  buildNvim();
  buildLazygit();
  buildBtop();
  buildSpark();
  fillLogs();
  buildDots();

  var saved = store("itachi-theme");
  theme = saved === "light" || saved === "dark" ? saved : matchMedia("(prefers-color-scheme: light)").matches ? "light" : "dark";
  applyTheme(theme);
  go(0);
  clock();
  setInterval(clock, 30000);

  $("themeBtn").addEventListener("click", function () { setTheme(theme === "dark" ? "light" : "dark", true); });
  $("launchBtn").addEventListener("click", openLauncher);
  function palOpen(o) {
    var w = $("palwin");
    var on = o === undefined ? !w.classList.contains("open") : o;
    w.classList.toggle("open", on);
    if (on) $("palClose").focus(); else $("palBtn").focus();
  }
  $("palBtn").addEventListener("click", function () { palOpen(); });
  $("palClose").addEventListener("click", function () { palOpen(false); });
  document.addEventListener("click", function (e) {
    var b = e.target.closest(".sw");
    if (b) return copy(b.dataset.hex, b.dataset.hex);
    if (e.target.closest("[data-open-pal]")) palOpen(true);
  });
  $("lq").addEventListener("input", function () { lsel = 0; renderLauncher(); });
  $("ll").addEventListener("click", function (e) {
    var b = e.target.closest("button");
    if (b) pick(+b.dataset.i);
  });
  $("launch").addEventListener("mousedown", function (e) { if (e.target === this) closeLauncher(); });
  $("lq").addEventListener("keydown", function (e) {
    var items = renderLauncher();
    if (e.key === "ArrowDown" || e.key === "ArrowUp") {
      e.preventDefault();
      lsel = (lsel + (e.key === "ArrowDown" ? 1 : -1) + items.length) % (items.length || 1);
      renderLauncher();
    } else if (e.key === "Enter" && items.length) {
      e.preventDefault();
      pick(items[lsel]);
    }
  });
  addEventListener("keydown", function (e) {
    if (e.ctrlKey || e.altKey) return;
    if (lopen) {
      if (e.key === "Escape") { e.preventDefault(); closeLauncher(); }
      if (e.key === "Tab") { e.preventDefault(); $("lq").focus(); }
      return;
    }
    if (e.key === "Escape" && $("palwin").classList.contains("open")) { palOpen(false); return; }
    var t = e.target.tagName;
    if (t === "INPUT" || t === "TEXTAREA") return;
    if (e.key === "p") palOpen();
    else if (e.key === "/") { e.preventDefault(); openLauncher(); }
    else if (e.key === "ArrowRight" && t !== "BUTTON") go(cur + 1);
    else if (e.key === "ArrowLeft" && t !== "BUTTON") go(cur - 1);
    else if (/^[1-9]$/.test(e.key) && +e.key <= wss.length && !e.metaKey) go(+e.key - 1);
  });
})();
