#!/usr/bin/bash

# Random Number Generator
MAX=10
MIN=0
NUM=$((SRANDOM % (MAX - MIN + 1) + MIN))
cfg=/home/hibi/.config/fastfetch/config.jsonc
source /home/hibi/Dotfiles/fastfetch/DATABASE.sh

tmp=$(mktemp -p /home/hibi/Dotfiles/fastfetch/)
# cat /home/hibi/Dotfiles/fastfetch/Template.jsonc >"$tmp"

IFS= read -r -d '' text <<'EOF' || true
{
  "$schema": "https://github.com/fastfetch-cli/fastfetch/raw/master/doc/json_schema.json",
  "logo": {
    "type": "kitty",
    "source": "REPLACE THIS PART!",
    "width": 27,
    "height": 12,
    "padding": {
      "top": 4,
      "bottom": 4,
      "left": 8,
      "right": 12,
    }
  },
  "display": {
      "separator": " ",
  },
  "modules": [
    "break",
    {
      "type":"custom",
      "format":"\u001b[90m",
    },
    {
      "type":"custom",
      "format":"\u001b[90;3m  REPLACE THIS! 1",
    },
    {
      "type":"custom",
      "format":"\u001b[90;3m  REPLACE THIS! 2",
    },
    {
      "type":"custom",
      "format":"\u001b[90;3m  REPLACE THIS! 3",
    },
    {
      "type":"custom",
      "format":"\u001b[90m                                                           ",
    },
    {
      "key": "\u001b[90;3m╭───────────╮",
      "type": "custom"
    },
    {
      "key": "\u001b[90;3m│{#keys} \u001b[37m user{#keys}    \u001b[90;3m│",
      "type": "title",
      "format": "{user-name}"
    },
    {
      "key": "\u001b[90;3m│{#keys} \u001b[37m󰇅 hname{#keys}   \u001b[90;3m│",
      "type": "title",
      "format": "{host-name}"
    },
    {
      "key": "\u001b[90;3m│{#keys} \u001b[37m󰅐 uptime{#keys}  \u001b[90;3m│",
      "type": "uptime"
    },
    {
        "key": "\u001b[90;3m│{#keys} \u001b[37m{icon} distro{#keys}  \u001b[90;3m│",
        "type": "os"
    },
    {
      "key": "\u001b[90;3m│{#keys} \u001b[37m kernel{#keys}  \u001b[90;3m│",
      "type": "kernel"
    },
    {
      "key": "\u001b[90;3m│{#keys} \u001b[37m󰇄 desktop{#keys} \u001b[90;3m│",
      "type": "de"
    },
    {
      "key": "\u001b[90;3m│{#keys} \u001b[37m term{#keys}    \u001b[90;3m│",
      "type": "terminal"
    },
    {
      "key": "\u001b[90;3m│{#keys} \u001b[37m editor{#keys}  \u001b[90;3m│",
      "type": "command",
      "text": "nvim --version | head -1"
    },
    {
      "key": "\u001b[90;3m│{#keys} \u001b[37m shell{#keys}   \u001b[90;3m│",
      "type": "shell"
    },
    {
      "key": "\u001b[90;3m│{#keys} \u001b[37m󰁹 battery{#keys} \u001b[90;3m│",
      "type": "battery"
    },
    {
      "key": "\u001b[90;3m│{#keys} \u001b[37m pkg{#keys}     \u001b[90;3m│",
      "type": "packages"
    },
    {
      "key": "\u001b[90;3m│{#keys} \u001b[37m󰉉 disk{#keys}    \u001b[90;3m│",
      "type": "disk"
    },
    {
      "key": "\u001b[90;3m│{#keys} \u001b[37m memory{#keys}  \u001b[90;3m│",
      "type": "memory"
    },
    {
      "key": "\u001b[90;3m╰───────────╯",
      "type": "custom"
    },
  ]
}
EOF

printf '%s\n' "$text" >"$tmp"
if [[ $NUM -eq 4 || $NUM -eq 5 || $NUM -eq 6 ]]; then
  sed -i '35a\
    {\
      "type":"custom",\
      "format":"\\u001b[90;3m  REPLACE THIS! 4",\
    },' /home/hibi/Dotfiles/fastfetch/tmp*
fi

# echo "DEBUG_NUM = $NUM"
# echo "DEBUG $tmp""
# echo "DEBUG ${b[$NUM]}""
# echo "DEBUG ${c[$NUM]}""
# echo "DEBUG ${d[$NUM]}""

# Text find and replace with Sed
sed -i "s|$x|$a|" "$tmp"
sed -i "s/$y/${b[$NUM]}/" "$tmp"
sed -i "s/$z/${c[$NUM]}/" "$tmp"
sed -i "s/$v/${d[$NUM]}/" "$tmp"
sed -i "s/$V/${e[$NUM]}/" "$tmp"
ln -sf $tmp $cfg
fastfetch &&
  rm $tmp
