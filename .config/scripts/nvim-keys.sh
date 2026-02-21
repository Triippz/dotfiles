#!/usr/bin/env bash
# Neovim keybinding cheatsheet — Tokyo Night palette, Nerd Font icons
# Interactive TUI with live filtering for use in Ghostty split panes
# Usage: keys (via alias in .zsh_aliases)
#        keys --static   (non-interactive, plain output)
#        keys --refresh  (regenerate dynamic plugin cache)

# ── Tokyo Night Colors ──────────────────────────────────────────────
BLUE='\033[1;38;2;122;162;247m'      # #7aa2f7 — title
MAGENTA='\033[38;2;187;154;247m'     # #bb9af7 — nvim icon
OVERLAY='\033[3;38;2;86;95;137m'     # #565f89 — subtle text (italic)
GREEN='\033[1;38;2;158;206;106m'     # #9ece6a — <Space> highlight
ORANGE='\033[38;2;255;158;100m'      # #ff9e64 — section icons
YELLOW='\033[1;38;2;224;175;104m'    # #e0af68 — section names
CYAN='\033[1;3;38;2;125;207;255m'    # #7dcfff — leader keys (bold+italic)
TEAL='\033[1;38;2;115;218;202m'      # #73daca — bare/ctrl keys
WHITE='\033[38;2;192;202;245m'       # #c0caf5 — descriptions
DIM='\033[38;2;84;92;126m'           # #545c7e — dividers & box
RED='\033[1;38;2;247;118;142m'       # #f7768e — filter active indicator
RST='\033[0m'

# ── Precomputed strings ─────────────────────────────────────────────
DIVIDER="────────────────────────────────────────────────"
PADDING="              "

# ── Lowercase helper (bash 3.2 compat) ──────────────────────────────
to_lower() { printf '%s' "$1" | tr '[:upper:]' '[:lower:]'; }

# ── Keybinding Data ─────────────────────────────────────────────────
# Format: SECTION|ICON|KEY|DESCRIPTION|TYPE (bare or leader)
KEYDATA="QUICK START|🚀|:w|Save file|bare
QUICK START|🚀|:q|Quit|bare
QUICK START|🚀|:wq|Save and quit|bare
QUICK START|🚀|:q!|Quit without saving|bare
QUICK START|🚀|i|Start editing (insert mode)|bare
QUICK START|🚀|Esc|Stop editing (normal mode)|bare
QUICK START|🚀|\\|Toggle file tree|bare
QUICK START|🚀|-|Open file browser (oil)|bare
QUICK START|🚀|<leader>e|Reveal file in tree|leader
QUICK START|🚀|<leader>ss|Find files|leader
QUICK START|🚀|<leader>sg|Search by grep|leader
QUICK START|🚀|<leader><space>|Switch buffers|leader
QUICK START|🚀|C-h / j / k / l|Move between windows|bare
QUICK START|🚀|<leader>gd|Diff all changes|leader
QUICK START|🚀|<leader>lg|LazyGit|leader
COMMAND LINE||:|Enter command mode|bare
COMMAND LINE||:w|Write (save) file|bare
COMMAND LINE||:q|Quit window|bare
COMMAND LINE||:wq / :x / ZZ|Write and quit|bare
COMMAND LINE||:q! / ZQ|Quit without saving|bare
COMMAND LINE||:wa / :qa|Write all / quit all|bare
COMMAND LINE||:e {file}|Edit (open) a file|bare
COMMAND LINE||:r {file}|Read file into buffer|bare
COMMAND LINE||:!{cmd}|Run shell command|bare
COMMAND LINE||:%|Current file (in ex commands)|bare
COMMAND LINE||Ctrl+z|Suspend Neovim|bare
BUFFERS|󰈔|:ls / :buffers|List open buffers|bare
BUFFERS|󰈔|:bn / :bp|Next / previous buffer|bare
BUFFERS|󰈔|:bd|Delete (close) buffer|bare
BUFFERS|󰈔|:b {name}|Go to buffer by name|bare
BUFFERS|󰈔|:b {n}|Go to buffer by number|bare
BUFFERS|󰈔|Ctrl+^|Toggle last two buffers|bare
WINDOWS||:sp / :vsp|Horizontal / vertical split|bare
WINDOWS||C-w s / C-w v|Split horizontal / vertical|bare
WINDOWS||C-w c / C-w q|Close window / quit window|bare
WINDOWS||C-w o|Close all other windows|bare
WINDOWS||C-w w|Cycle to next window|bare
WINDOWS||C-w t / C-w b|Jump to top / bottom window|bare
WINDOWS||C-w p|Jump to previous window|bare
WINDOWS||C-w H / J / K / L|Move window far left/bot/top/right|bare
WINDOWS||C-w x|Exchange with next window|bare
WINDOWS||C-w r / C-w R|Rotate windows down / up|bare
WINDOWS||C-w =|Equalize window sizes|bare
WINDOWS||C-w + / C-w -|Increase / decrease height|bare
WINDOWS||C-w > / C-w <|Increase / decrease width|bare
WINDOWS||C-w _ / C-w \\|Set window max height / width|bare
TABS|󰓩|:tabnew|Open new tab|bare
TABS|󰓩|:tabclose|Close current tab|bare
TABS|󰓩|gt / gT|Next / previous tab|bare
TABS|󰓩|{n}gt|Go to tab number n|bare
TABS|󰓩|:tabmove {n}|Move tab to position n|bare
MOTION|󰁔|h / j / k / l|Move left / down / up / right|bare
MOTION|󰁔|w / W|Next word / WORD|bare
MOTION|󰁔|b / B|Prev word / WORD|bare
MOTION|󰁔|e / E|End of word / WORD|bare
MOTION|󰁔|0 / ^ / $|Line start / first char / end|bare
MOTION|󰁔|gg / G|File start / end|bare
MOTION|󰁔|{ / }|Prev / next paragraph|bare
MOTION|󰁔|H / M / L|Screen top / middle / bottom|bare
MOTION|󰁔|Ctrl+d / Ctrl+u|Half-page down / up|bare
MOTION|󰁔|Ctrl+f / Ctrl+b|Full-page down / up|bare
MOTION|󰁔|f{c} / F{c}|Find char forward / backward|bare
MOTION|󰁔|t{c} / T{c}|Till char forward / backward|bare
MOTION|󰁔|; / ,|Repeat / reverse char search|bare
MOTION|󰁔|%|Jump to matching bracket|bare
MOTION|󰁔|+ / -|Next / prev line first non-blank|bare
MOTION|󰁔|ge / gE|End of prev word / WORD|bare
MOTION|󰁔|) / (|Next / prev sentence|bare
MOTION|󰁔|gj / gk|Screen line down / up|bare
MOTION|󰁔|g0 / g$|Screen line start / end|bare
MOTION|󰁔|N%|Go to N% through file|bare
MOTION|󰁔|\`\`|Jump to position before last jump|bare
MOTION|󰁔|\`.|Jump to position of last change|bare
SCROLLING|󰍽|zz|Center cursor line on screen|bare
SCROLLING|󰍽|zt / zb|Cursor line to top / bottom|bare
SCROLLING|󰍽|Ctrl+e / Ctrl+y|Scroll down / up one line|bare
SCROLLING|󰍽|zh / zl|Scroll screen right / left|bare
JUMP LIST||Ctrl+o|Jump to older position|bare
JUMP LIST||Ctrl+i|Jump to newer position|bare
JUMP LIST||g;|Jump to older change position|bare
JUMP LIST||g,|Jump to newer change position|bare
JUMP LIST||:jumps|Show jump list|bare
JUMP LIST||:changes|Show change list|bare
EDITING||i / I|Insert before cursor / at line start|bare
EDITING||a / A|Append after cursor / at line end|bare
EDITING||o / O|New line below / above|bare
EDITING||s / S|Substitute char / line|bare
EDITING||c{motion} / C|Change motion / to line end|bare
EDITING||r{c} / R|Replace char / enter replace mode|bare
EDITING||u / Ctrl+r|Undo / redo|bare
EDITING||gI|Insert text in column 1|bare
EDITING||U|Restore last changed line|bare
EDITING||gJ|Join lines without space|bare
INSERT MODE||Ctrl+o|Execute one normal command|bare
INSERT MODE||Ctrl+w|Delete word before cursor|bare
INSERT MODE||Ctrl+u|Delete to start of line|bare
INSERT MODE||Ctrl+t / Ctrl+d|Indent / de-indent line|bare
INSERT MODE||Ctrl+r {reg}|Insert register contents|bare
INSERT MODE||Ctrl+a|Re-insert last inserted text|bare
INSERT MODE||Ctrl+n / Ctrl+p|Built-in next / prev completion|bare
INSERT MODE||Ctrl+e / Ctrl+y|Insert char from below / above|bare
INSERT MODE||Ctrl+v {char}|Insert character literally|bare
INSERT MODE||Ctrl+c|Exit insert mode (no abbrev)|bare
VISUAL|󰒅|v|Visual character mode|bare
VISUAL|󰒅|V|Visual line mode|bare
VISUAL|󰒅|Ctrl+v|Visual block mode|bare
VISUAL|󰒅|> / <|Indent / outdent selection|bare
VISUAL|󰒅|gv|Reselect last visual selection|bare
VISUAL|󰒅|o|Move to other end of selection|bare
VISUAL|󰒅|I (block)|Insert before each block line|bare
VISUAL|󰒅|A (block)|Append after each block line|bare
CUT & PASTE||d / dd / D|Delete motion / line / to end|bare
CUT & PASTE||y / yy / Y|Yank motion / line / to end|bare
CUT & PASTE||p / P|Paste after / before cursor|bare
CUT & PASTE||x / X|Delete char forward / backward|bare
CUT & PASTE||J|Join line below to current|bare
CUT & PASTE||\"reg y / \"reg p|Yank / paste with register|bare
TEXT OBJECTS||iw / aw|Inner word / a word|bare
TEXT OBJECTS||i\" / a\"|Inner / around double quotes|bare
TEXT OBJECTS||i' / a'|Inner / around single quotes|bare
TEXT OBJECTS||i( / a(|Inner / around parentheses|bare
TEXT OBJECTS||i{ / a{|Inner / around curly braces|bare
TEXT OBJECTS||i[ / a[|Inner / around square brackets|bare
TEXT OBJECTS||it / at|Inner / around HTML tags|bare
TEXT OBJECTS||aW / iW|A / inner blank-sep WORD|bare
TEXT OBJECTS||as / is|A / inner sentence|bare
TEXT OBJECTS||ap / ip|A / inner paragraph|bare
TEXT OBJECTS||ab / ib|A / inner ( ) block|bare
TEXT OBJECTS||aB / iB|A / inner { } block|bare
TEXT OBJECTS||a> / i>|A / inner < > block|bare
OPERATORS||.|Repeat last change|bare
OPERATORS||~ / g~{motion}|Toggle case char / motion|bare
OPERATORS||gu{motion} / gU{motion}|Lowercase / uppercase motion|bare
OPERATORS||gq{motion}|Format text to textwidth|bare
OPERATORS||= / ==|Auto-indent motion / line|bare
OPERATORS||<< / >>|De-indent / indent line|bare
OPERATORS||Ctrl+a / Ctrl+x|Increment / decrement number|bare
OPERATORS||g Ctrl+a|Sequential increment (visual)|bare
OPERATORS||!{motion}{cmd}|Filter through shell command|bare
REGISTERS|󰅍|\"\"|Default register (last d/c/s/x/y)|bare
REGISTERS|󰅍|\"0|Last yank register|bare
REGISTERS|󰅍|\"+|System clipboard register|bare
REGISTERS|󰅍|\".|Last inserted text|bare
REGISTERS|󰅍|\":|Last ex command|bare
REGISTERS|󰅍|\"%|Current filename|bare
REGISTERS|󰅍|\"/|Last search pattern|bare
REGISTERS|󰅍|\"_|Black hole register (discard)|bare
REGISTERS|󰅍|:reg|View all registers|bare
MARKS||m{a-z}|Set mark|bare
MARKS||m{A-Z}|Set global mark (cross-file)|bare
MARKS||\`{a-z}|Jump to mark|bare
MARKS||\`{A-Z}|Jump to global mark|bare
MARKS||''|Jump to last jump position|bare
MARKS||\`.|Jump to last edit position|bare
MARKS||\`0|Jump to last exit position|bare
MARKS||\`[ / \`]|Start / end of last operation|bare
MARKS||\`< / \`>|Start / end of last visual|bare
SEARCH & REPLACE||/{pat}|Search forward|bare
SEARCH & REPLACE||?{pat}|Search backward|bare
SEARCH & REPLACE||n / N|Next / prev search match|bare
SEARCH & REPLACE||* / #|Search word under cursor fwd / bwd|bare
SEARCH & REPLACE||:s/old/new/g|Replace in line|bare
SEARCH & REPLACE||:%s/old/new/gc|Replace in file (confirm)|bare
SEARCH & REPLACE||g* / g#|Partial word search fwd / bwd|bare
SEARCH & REPLACE||gd / gD|Go to local / global declaration|bare
SEARCH & REPLACE||:g/{pat}/{cmd}|Execute cmd on matching lines|bare
MACROS||q{a-z}|Start recording macro|bare
MACROS||q|Stop recording macro|bare
MACROS||@{a-z}|Play macro|bare
MACROS||@@|Replay last macro|bare
FOLDS||za|Toggle fold|bare
FOLDS||zo / zc|Open / close fold|bare
FOLDS||zR / zM|Open all / close all folds|bare
FOLDS||zf{motion}|Create fold manually|bare
FOLDS||zd / zD|Delete fold / all folds under cursor|bare
FOLDS||zO / zC|Open / close all folds under cursor|bare
FOLDS||zm / zr|Fold more / reduce folding|bare
FOLDS||zn / zN|Disable / enable folding|bare
FOLDS||zi|Toggle folding on/off|bare
QUICKFIX||:copen / :cclose|Open / close quickfix list|bare
QUICKFIX||:cn / :cp|Next / previous quickfix item|bare
QUICKFIX||:cfirst / :clast|First / last quickfix item|bare
QUICKFIX||:cdo {cmd}|Run command on all quickfix items|bare
QUICKFIX||:make|Run make, jump to errors|bare
SPELL|󰓆|]s / [s|Next / previous misspelling|bare
SPELL|󰓆|z=|Suggest corrections|bare
SPELL|󰓆|zg / zw|Add / remove word from spellfile|bare
SPELL|󰓆|:set spell|Enable spell checking|bare
HELP|󰋖|:h {topic}|Open help for topic|bare
HELP|󰋖|Ctrl+]|Follow help tag (jump to link)|bare
HELP|󰋖|Ctrl+t / Ctrl+o|Jump back from tag / position|bare
HELP|󰋖|K|Keyword help (man page / docs)|bare
HELP|󰋖|:options|Open options browser|bare
CORE||Esc|Clear search highlights|bare
CORE||C-h / j / k / l|Window focus|bare
CORE||<leader>q|Diagnostic quickfix|leader
CORE||Esc Esc|Exit terminal mode|bare
CORE||Alt+h / j / k / l|Resize splits|bare
CORE||-|Open file explorer|bare
CORE||<leader>f|Format buffer|leader
CORE||<leader>?|Search keymaps|leader
SEARCH||<leader>ss|Smart find files|leader
SEARCH||<leader><space>|Find existing buffers|leader
SEARCH||<leader>sg|Search by grep|leader
SEARCH||<leader>sn|Search Neovim config|leader
SEARCH||<leader>sf|Search files|leader
SEARCH||<leader>sp|Search pickers|leader
SEARCH||<leader>s.|Search recent files|leader
SEARCH||<leader>sk|Search keymaps|leader
SEARCH||<leader>sw|Search current word|leader
SEARCH||<leader>sr|Resume last search|leader
SEARCH||<leader>sh|Search help|leader
SEARCH||<leader>sd|Search diagnostics|leader
SEARCH||<leader>s/|Search in open files|leader
SEARCH||<leader>/|Fuzzy find in buffer|leader
LSP|󰒋|<leader>rn|Rename symbol|leader
LSP|󰒋|<leader>ca|Code action|leader
LSP|󰒋|<leader>cd|Hover docs|leader
LSP|󰒋|gr|Go to references|bare
LSP|󰒋|gI|Go to implementation|bare
LSP|󰒋|gd|Go to definition|bare
LSP|󰒋|gD|Go to declaration|bare
LSP|󰒋|gt|Go to type definition|bare
LSP|󰒋|<leader>ds|Document symbols|leader
LSP|󰒋|<leader>ws|Workspace symbols|leader
LSP|󰒋|<leader>th|Toggle inlay hints|leader
TREESITTER||M-space|Incremental selection (expand)|bare
TREESITTER||Backspace|Shrink selection (in visual)|bare
TREESITTER||af / if|Outer / inner function|bare
TREESITTER||ac / ic|Outer / inner class|bare
TREESITTER||as|Select language scope|bare
TREESITTER||<leader>xs|Swap parameter with next|leader
TREESITTER||<leader>xS|Swap parameter with previous|leader
COMPLETION|󰄴|Enter|Accept completion|bare
COMPLETION|󰄴|Tab / S-Tab|Snippet: next / prev field|bare
COMPLETION|󰄴|C-space|Show menu / toggle docs|bare
COMPLETION|󰄴|C-n / C-p|Next / prev completion item|bare
COMPLETION|󰄴|C-e|Dismiss completion menu|bare
COMPLETION|󰄴|C-k|Toggle signature help|bare
COMPLETION|󰄴|C-y|Accept completion (default)|bare
GIT||]c / [c|Next / prev hunk|bare
GIT||<leader>hs|Stage hunk|leader
GIT||<leader>hr|Reset hunk|leader
GIT||<leader>hS|Stage buffer|leader
GIT||<leader>hu|Undo stage hunk|leader
GIT||<leader>hR|Reset buffer|leader
GIT||<leader>hp|Preview hunk|leader
GIT||<leader>hb|Blame line|leader
GIT||<leader>hd|Diff view|leader
GIT||<leader>hD|Diff last commit|leader
GIT||<leader>tb|Toggle blame|leader
GIT||<leader>tD|Toggle deleted|leader
GIT VIEWS||<leader>gd|Diff view (all changes)|leader
GIT VIEWS||<leader>gh|File history|leader
GIT VIEWS||<leader>gH|Branch history|leader
GIT VIEWS||<leader>gc|Close diff view|leader
SURROUND|󰅲|sa{motion}{char}|Add surrounding|bare
SURROUND|󰅲|sd{char}|Delete surrounding|bare
SURROUND|󰅲|sr{old}{new}|Replace surrounding|bare
SURROUND|󰅲|sf{char}|Find next surrounding|bare
SURROUND|󰅲|sF{char}|Find previous surrounding|bare
SURROUND|󰅲|sh{char}|Highlight surrounding|bare
TOOLS|󰛢|<leader>lg|LazyGit|leader
TOOLS|󰛢|<leader>un|Toggle notifications|leader
TOOLS|󰛢|Ctrl+/|Toggle comment|bare
TOOLS|󰛢|\\|File tree (neo-tree)|bare
TOOLS|󰛢|]] / [[|Next / prev reference|bare"

# ── Dynamic Plugin Detection ─────────────────────────────────────────
# Discovers plugin keybindings from the live Neovim config via
# `nvim --headless`. Uses a 24h cache to avoid startup delay.
# Cache is invalidated when lazy-lock.json changes or --refresh is used.

DYNAMIC_CACHE="${HOME}/.cache/nvim-keys-dynamic.txt"
LAZY_LOCK="${HOME}/.config/nvim/lazy-lock.json"

discover_plugin_keys() {
  local mapfile="/tmp/.nvim-keys-maps-$$"

  # Use Lua API to dump maps to a file (redir approach hangs in headless)
  nvim --headless \
    -c "lua local maps = vim.api.nvim_exec2('verbose map', {output=true}).output; vim.fn.writefile(vim.split(maps, '\n'), '$mapfile'); vim.cmd('qa!')" \
    2>/dev/null &
  local nvim_pid=$!

  # Wait up to 8 seconds
  local waited=0
  while kill -0 "$nvim_pid" 2>/dev/null && [ $waited -lt 8 ]; do
    sleep 1
    waited=$((waited + 1))
  done
  if kill -0 "$nvim_pid" 2>/dev/null; then
    kill "$nvim_pid" 2>/dev/null
    rm -f "$mapfile"
    return 1
  fi

  [ ! -f "$mapfile" ] && return 1
  local raw_maps
  raw_maps=$(cat "$mapfile")
  rm -f "$mapfile"
  [ -z "$raw_maps" ] && return 1

  # Collect all static keys for dedup (lowercase, stripped)
  # Also split combined keys like "C-h / j / k / l" into individual entries
  local static_keys=""
  while IFS='|' read -r _ _ skey _ _; do
    [ -z "$skey" ] && continue
    local full_key
    full_key=$(printf '%s' "$skey" | tr '[:upper:]' '[:lower:]' | sed 's/[[:space:]]//g')
    static_keys="${static_keys}|${full_key}|"
    # Also add individual keys split by " / "
    local IFS_SAVE="$IFS"
    local prefix=""
    IFS='/'
    for part in $skey; do
      local single
      single=$(printf '%s' "$part" | tr '[:upper:]' '[:lower:]' | sed 's/[[:space:]]//g')
      [ -z "$single" ] && continue
      static_keys="${static_keys}|${single}|"
      # Track ctrl/alt prefix for combined notations like "C-h / j / k / l"
      case "$single" in
        c-*|ctrl+*) prefix="c-" ;;
        alt+*) prefix="alt+" ;;
      esac
      # Add ctrl+x, c-x variants for ctrl keys
      case "$single" in
        c-*)
          static_keys="${static_keys}|ctrl+${single#c-}|"
          ;;
        ctrl+*)
          static_keys="${static_keys}|c-${single#ctrl+}|"
          ;;
        *)
          # If previous key had a prefix (C-h / j / k / l pattern), add prefixed version
          if [ -n "$prefix" ]; then
            static_keys="${static_keys}|${prefix}${single}|"
            static_keys="${static_keys}|ctrl+${single}|"
          fi
          ;;
      esac
    done
    IFS="$IFS_SAVE"
  done <<< "$KEYDATA"

  local entries=""
  local prev_key="" prev_desc=""

  while IFS= read -r line; do
    # Skip empty lines and "Last set from" lines
    case "$line" in
      "") continue ;;
      *"Last set from"*) continue ;;
    esac

    # Match mapping lines: mode char (col 1) + exactly 2 spaces + key
    # Description lines start with 4+ spaces — the regex below excludes them
    if printf '%s' "$line" | grep -qE '^[nvsxo!ilct]  [^ ]|^   [^ ]'; then
      local mode key
      mode=$(printf '%s' "$line" | cut -c1)

      # Extract key (second field, after mode + spaces)
      key=$(printf '%s' "$line" | sed 's/^.\{1\}  *//' | awk '{print $1}')

      # Skip if key is empty or internal
      [ -z "$key" ] && continue
      case "$key" in
        "<Plug>"*|"<SNR>"*|"<Nop>"*) continue ;;
      esac

      # Skip non-normal/visual modes (keep n, v, x, and space/blank for all)
      case "$mode" in
        n|v|x|" ") ;;
        *) prev_key=""; continue ;;
      esac

      prev_key="$key"
      prev_desc=""
    elif [ -n "$prev_key" ] && printf '%s' "$line" | grep -qE '^    +[^ ]'; then
      # Description line (indented with 4+ spaces)
      local desc
      desc=$(printf '%s' "$line" | sed 's/^[[:space:]]*//')

      # Skip framework/internal/unhelpful descriptions
      case "$desc" in
        *"<Lua"*|":help"*|"<Nop>"*|"<Plug>"*) prev_key=""; continue ;;
        "which_key_ignore"*) prev_key=""; continue ;;
        "vim.lsp."*|"vim.snippet."*|"vim.diagnostic."*) prev_key=""; continue ;;
        ":"[a-z]*) prev_key=""; continue ;;  # bare ex commands like :bnext
      esac

      # Clean up [X] bracket notation in descriptions (e.g. "[S]earch [F]iles" -> "Search Files")
      # Also clean standalone bracket markers like "[ ] Find" or "[/] Search"
      desc=$(printf '%s' "$desc" | sed 's/\[\([A-Za-z]\)\]/\1/g; s/\[[^]]*\] *//g; s/^  *//; s/  */ /g')
      prev_desc="$desc"

      # Normalize the key for display
      local display_key
      display_key=$(printf '%s' "$prev_key" | sed 's/<Space>/<leader>/g')

      # Check for duplicate against static keys
      local check_key
      check_key=$(printf '%s' "$display_key" | tr '[:upper:]' '[:lower:]' | sed 's/[[:space:]]//g')
      case "$static_keys" in
        *"|${check_key}|"*) prev_key=""; continue ;;
      esac
      # Also try normalizing <C-X> -> ctrl+x and c-x for ctrl key matching
      local check_key2
      check_key2=$(printf '%s' "$display_key" | tr '[:upper:]' '[:lower:]' | sed 's/[[:space:]]//g; s/<c-\([^>]*\)>/ctrl+\1/g')
      if [ "$check_key2" != "$check_key" ]; then
        case "$static_keys" in
          *"|${check_key2}|"*) prev_key=""; continue ;;
        esac
      fi
      # Also try <C-X> -> c-x
      local check_key3
      check_key3=$(printf '%s' "$display_key" | tr '[:upper:]' '[:lower:]' | sed 's/[[:space:]]//g; s/<c-\([^>]*\)>/c-\1/g')
      if [ "$check_key3" != "$check_key" ]; then
        case "$static_keys" in
          *"|${check_key3}|"*) prev_key=""; continue ;;
        esac
      fi

      # Determine type
      local ktype="bare"
      case "$display_key" in
        *"<leader>"*) ktype="leader" ;;
      esac

      if [ -n "$prev_desc" ]; then
        # Skip if we already have this exact key in dynamic entries
        local entry_line="PLUGINS|󰏗|${display_key}|${prev_desc}|${ktype}"
        case "$entries" in
          *"${display_key}|${prev_desc}"*) ;;  # already added
          *)
            entries="${entries}${entry_line}
" ;;
        esac
      fi
      prev_key=""
    else
      prev_key=""
    fi
  done <<< "$raw_maps"

  [ -z "$entries" ] && return 1
  printf '%s' "$entries"
}

load_dynamic_keys() {
  # Skip if nvim not available
  command -v nvim &>/dev/null || return

  local use_cache=1

  # --refresh flag forces regeneration
  if [ "$1" = "--refresh" ]; then
    use_cache=0
  fi

  # Check cache validity
  if [ $use_cache -eq 1 ] && [ -f "$DYNAMIC_CACHE" ]; then
    # Invalidate if lazy-lock.json is newer than cache
    if [ -f "$LAZY_LOCK" ] && [ "$LAZY_LOCK" -nt "$DYNAMIC_CACHE" ]; then
      use_cache=0
    fi

    # Invalidate if cache is older than 24 hours
    if [ $use_cache -eq 1 ]; then
      local cache_age
      if [[ "$OSTYPE" == darwin* ]]; then
        cache_age=$(( $(date +%s) - $(stat -f %m "$DYNAMIC_CACHE") ))
      else
        cache_age=$(( $(date +%s) - $(stat -c %Y "$DYNAMIC_CACHE") ))
      fi
      [ "$cache_age" -gt 86400 ] && use_cache=0
    fi
  else
    use_cache=0
  fi

  local dynamic_entries=""
  if [ $use_cache -eq 1 ]; then
    dynamic_entries=$(cat "$DYNAMIC_CACHE" 2>/dev/null)
  else
    dynamic_entries=$(discover_plugin_keys)
    if [ -n "$dynamic_entries" ]; then
      mkdir -p "$(dirname "$DYNAMIC_CACHE")"
      printf '%s' "$dynamic_entries" > "$DYNAMIC_CACHE"
    fi
  fi

  if [ -n "$dynamic_entries" ]; then
    KEYDATA="${KEYDATA}
${dynamic_entries}"
    HAS_PLUGINS=1
  fi
}

HAS_PLUGINS=0

# Handle --refresh flag
if [ "$1" = "--refresh" ]; then
  load_dynamic_keys "--refresh"
  shift
else
  load_dynamic_keys
fi

# ── Parse data into arrays ──────────────────────────────────────────
SECTIONS=()
ICONS=()
KEYS=()
DESCS=()
TYPES=()
SEARCH_STRS=()  # pre-computed lowercase for fast filtering
ENTRY_COUNT=0

while IFS='|' read -r sec icon key desc type; do
  [ -z "$sec" ] && continue
  SECTIONS[ENTRY_COUNT]="$sec"
  ICONS[ENTRY_COUNT]="$icon"
  KEYS[ENTRY_COUNT]="$key"
  DESCS[ENTRY_COUNT]="$desc"
  TYPES[ENTRY_COUNT]="$type"
  SEARCH_STRS[ENTRY_COUNT]="$(printf '%s %s %s' "$key" "$desc" "$sec" | tr '[:upper:]' '[:lower:]')"
  ENTRY_COUNT=$((ENTRY_COUNT + 1))
done <<< "$KEYDATA"

# ── Section display order ───────────────────────────────────────────
SECTION_ORDER=(
  "QUICK START"
  "COMMAND LINE" "BUFFERS" "WINDOWS" "TABS"
  "MOTION" "SCROLLING" "JUMP LIST" "EDITING" "INSERT MODE"
  "VISUAL" "CUT & PASTE" "TEXT OBJECTS" "OPERATORS"
  "REGISTERS" "MARKS" "SEARCH & REPLACE" "MACROS" "FOLDS"
  "QUICKFIX" "SPELL" "HELP"
  "CORE" "SEARCH" "LSP" "TREESITTER" "COMPLETION"
  "GIT" "GIT VIEWS" "SURROUND" "TOOLS"
)

# Add PLUGINS section only if dynamic entries were found
if [ $HAS_PLUGINS -eq 1 ]; then
  SECTION_ORDER+=("PLUGINS")
fi

# ── Build rendered lines (reused by both modes) ─────────────────────
build_lines() {
  local filter
  filter="$(to_lower "$1")"
  LINES=()
  LINE_COUNT=0

  for s in "${SECTION_ORDER[@]}"; do
    local section_has_match=0
    local section_icon=""
    local match_start=$LINE_COUNT

    # reserve space for section header (filled later if needed)
    local header_idx=$LINE_COUNT
    LINES[LINE_COUNT]=""
    LINE_COUNT=$((LINE_COUNT + 1))
    LINES[LINE_COUNT]=""
    LINE_COUNT=$((LINE_COUNT + 1))
    LINES[LINE_COUNT]=""
    LINE_COUNT=$((LINE_COUNT + 1))

    local i=0
    while [ $i -lt $ENTRY_COUNT ]; do
      if [ "${SECTIONS[$i]}" = "$s" ]; then
        section_icon="${ICONS[$i]}"

        # filter match using pre-computed lowercase search string
        if [ -n "$filter" ]; then
          case "${SEARCH_STRS[$i]}" in
            *"$filter"*) ;;
            *)
              i=$((i + 1))
              continue
              ;;
          esac
        fi

        section_has_match=1
        local key_color
        if [ "${TYPES[$i]}" = "leader" ]; then
          key_color="$CYAN"
        else
          key_color="$TEAL"
        fi
        LINES[LINE_COUNT]="$(printf "  ${key_color}%-20s${RST} ${WHITE}%s${RST}" "${KEYS[$i]}" "${DESCS[$i]}")"
        LINE_COUNT=$((LINE_COUNT + 1))
      fi
      i=$((i + 1))
    done

    if [ $section_has_match -eq 1 ]; then
      # fill in the section header
      if [ $header_idx -gt 0 ]; then
        LINES[$header_idx]=""
      else
        LINES[$header_idx]="SKIP"
      fi
      LINES[$((header_idx + 1))]="$(printf "  ${ORANGE}  %s${RST}  ${YELLOW}%s${RST}" "$section_icon" "$s")"
      LINES[$((header_idx + 2))]="$(printf "  ${DIM}%s${RST}" "$DIVIDER")"
    else
      # remove reserved header slots
      LINE_COUNT=$match_start
    fi
  done

  # remove leading blank line if first section
  if [ $LINE_COUNT -gt 0 ] && [ "${LINES[0]}" = "SKIP" ]; then
    # shift everything left by 1
    local j=0
    while [ $j -lt $((LINE_COUNT - 1)) ]; do
      LINES[$j]="${LINES[$((j + 1))]}"
      j=$((j + 1))
    done
    LINE_COUNT=$((LINE_COUNT - 1))
  fi
}

# ── Static mode ─────────────────────────────────────────────────────
print_static() {
  echo ""
  printf "  ${DIM}╭%s╮${RST}\n" "$DIVIDER"
  printf "  ${DIM}│${RST}  ${MAGENTA}󰀫${RST}  ${BLUE}NVIM KEYS${RST}   ${OVERLAY}leader = ${GREEN}<Space>${RST}%s${DIM}│${RST}\n" "$PADDING"
  printf "  ${DIM}╰%s╯${RST}\n" "$DIVIDER"

  build_lines ""
  local i=0
  while [ $i -lt $LINE_COUNT ]; do
    printf '%b\n' "${LINES[$i]}"
    i=$((i + 1))
  done

  echo ""
  printf "  ${OVERLAY}nvim-keys.sh — dotfiles/scripts${RST}\n"
  echo ""
}

# Non-interactive: --static flag or not a TTY
if [ "$1" = "--static" ] || [ ! -t 1 ]; then
  print_static
  exit 0
fi

# ── TUI Mode ────────────────────────────────────────────────────────
FILTER=""
SCROLL=0
TERM_ROWS=0
TERM_COLS=0
HEADER_LINES=5  # title box (3) + blank + filter prompt
FOOTER_LINES=2  # blank + hint line
NEEDS_REDRAW=1

get_term_size() {
  TERM_ROWS=$(tput lines)
  TERM_COLS=$(tput cols)
}

setup_terminal() {
  SAVED_STTY=$(stty -g)  # save full terminal state for restore
  tput smcup             # alternate screen buffer
  tput civis             # hide cursor
  stty -echo -icanon     # char-at-a-time input, no echo, output processing intact
  printf '\033[?7l'      # disable line wrap
}

cleanup() {
  printf '\033[?7h'  # re-enable line wrap
  tput cnorm 2>/dev/null  # show cursor
  tput rmcup 2>/dev/null  # leave alternate screen
  if [ -n "$SAVED_STTY" ]; then
    stty "$SAVED_STTY" 2>/dev/null  # restore exact terminal state
  else
    stty sane 2>/dev/null
  fi
}

trap cleanup EXIT INT TERM HUP
trap 'get_term_size; NEEDS_REDRAW=1' WINCH

setup_terminal
get_term_size

render() {
  local content_height=$((TERM_ROWS - HEADER_LINES - FOOTER_LINES))
  [ $content_height -lt 1 ] && content_height=1

  # clamp scroll
  local max_scroll=$((LINE_COUNT - content_height))
  [ $max_scroll -lt 0 ] && max_scroll=0
  [ $SCROLL -gt $max_scroll ] && SCROLL=$max_scroll
  [ $SCROLL -lt 0 ] && SCROLL=0

  # move to top-left
  tput cup 0 0

  # title box
  printf "  ${DIM}╭%s╮${RST}\033[K\n" "$DIVIDER"
  printf "  ${DIM}│${RST}  ${MAGENTA}󰀫${RST}  ${BLUE}NVIM KEYS${RST}   ${OVERLAY}leader = ${GREEN}<Space>${RST}%s${DIM}│${RST}\033[K\n" "$PADDING"
  printf "  ${DIM}╰%s╯${RST}\033[K\n" "$DIVIDER"

  # filter prompt
  printf "\033[K\n"
  if [ -n "$FILTER" ]; then
    printf "  ${RED}${RST} ${RED}%s${RST}${DIM}▌${RST}\033[K\n" "$FILTER"
  else
    printf "  ${DIM} type to filter...${RST}\033[K\n"
  fi

  # content area
  local end=$((SCROLL + content_height))
  [ $end -gt $LINE_COUNT ] && end=$LINE_COUNT

  local drawn=0
  local i=$SCROLL
  while [ $i -lt $end ]; do
    printf '%b\033[K\n' "${LINES[$i]}"
    drawn=$((drawn + 1))
    i=$((i + 1))
  done

  # clear remaining content area lines
  while [ $drawn -lt $content_height ]; do
    printf "\033[K\n"
    drawn=$((drawn + 1))
  done

  # footer
  printf "\033[K\n"
  if [ -n "$FILTER" ]; then
    printf "  ${OVERLAY}type to filter${RST} ${DIM}│${RST} ${OVERLAY}bksp clear${RST} ${DIM}│${RST} ${OVERLAY}esc quit${RST}\033[K"
  else
    printf "  ${OVERLAY}type to filter${RST} ${DIM}│${RST} ${OVERLAY}j/k scroll${RST} ${DIM}│${RST} ${OVERLAY}esc/q quit${RST}\033[K"
  fi

  NEEDS_REDRAW=0
}

# initial build + render
build_lines ""
render

# ── Input Loop ──────────────────────────────────────────────────────
while true; do
  # read a single byte
  IFS= read -rsn1 char

  # handle escape sequences (bash 3.2: read -t only supports integers)
  if [ "$char" = $'\x1b' ]; then
    # read next byte with 1s timeout to distinguish bare Esc from sequences
    IFS= read -rsn1 -t 1 next || next=""
    if [ "$next" = "[" ]; then
      IFS= read -rsn1 letter || letter=""
      case "$letter" in
        A) SCROLL=$((SCROLL - 1)); NEEDS_REDRAW=1 ;;  # up arrow
        B) SCROLL=$((SCROLL + 1)); NEEDS_REDRAW=1 ;;  # down arrow
      esac
    else
      # bare Esc or unrecognized sequence — quit
      break
    fi
  elif [ "$char" = $'\x03' ]; then
    # Ctrl+C
    break
  elif [ "$char" = $'\x7f' ] || [ "$char" = $'\x08' ]; then
    # Backspace
    if [ -n "$FILTER" ]; then
      FILTER="${FILTER%?}"
      SCROLL=0
      build_lines "$FILTER"
      NEEDS_REDRAW=1
    fi
  elif [ "$char" = "q" ] && [ -z "$FILTER" ]; then
    break
  elif [ "$char" = "j" ] && [ -z "$FILTER" ]; then
    SCROLL=$((SCROLL + 1))
    NEEDS_REDRAW=1
  elif [ "$char" = "k" ] && [ -z "$FILTER" ]; then
    SCROLL=$((SCROLL - 1))
    NEEDS_REDRAW=1
  elif [ "$char" = "G" ] && [ -z "$FILTER" ]; then
    SCROLL=$((LINE_COUNT - (TERM_ROWS - HEADER_LINES - FOOTER_LINES)))
    NEEDS_REDRAW=1
  elif [ "$char" = "g" ] && [ -z "$FILTER" ]; then
    IFS= read -rsn1 -t 1 char2 || char2=""
    if [ "$char2" = "g" ]; then
      SCROLL=0
      NEEDS_REDRAW=1
    fi
  elif [ -n "$char" ]; then
    FILTER="${FILTER}${char}"
    SCROLL=0
    build_lines "$FILTER"
    NEEDS_REDRAW=1
  fi

  if [ $NEEDS_REDRAW -eq 1 ]; then
    render
  fi
done
