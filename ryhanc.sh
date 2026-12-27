#!/usr/bin/env bash

ONION="ryhancl44icnnanghu5rj5jzejavnfj5vidifjvgslvs2ru3r6hk57id.onion"
SITE="https://ryhanc.wtf"
EMAIL="hello.ryhanc@gmail.com"

if [ -t 1 ]; then
  R=$'\e[0m'; B=$'\e[1m'; W=$'\e[38;5;255m'; G=$'\e[38;5;245m'; L=$'\e[38;5;154m'; A=$'\e[38;5;39m'
  C1=$'\e[38;5;21m'; C2=$'\e[38;5;27m'; C3=$'\e[38;5;33m'; C4=$'\e[38;5;39m'; C5=$'\e[38;5;45m'; C6=$'\e[38;5;51m'
else
  R=""; B=""; W=""; G=""; L=""; A=""; C1=""; C2=""; C3=""; C4=""; C5=""; C6=""
fi

cols() {
  local n="${COLUMNS:-}"
  if [ -z "$n" ] && command -v tput >/dev/null 2>&1; then n="$(tput cols 2>/dev/null)"; fi
  echo "${n:-80}"
}

banner() {
  echo
  if [ "$(cols)" -ge 52 ]; then
    printf '%s\n' \
      "${C1}██████╗ ██╗   ██╗██╗  ██╗ █████╗ ███╗   ██╗ ██████╗${R}" \
      "${C2}██╔══██╗╚██╗ ██╔╝██║  ██║██╔══██╗████╗  ██║██╔════╝${R}" \
      "${C3}██████╔╝ ╚████╔╝ ███████║███████║██╔██╗ ██║██║${R}" \
      "${C4}██╔══██╗  ╚██╔╝  ██╔══██║██╔══██║██║╚██╗██║██║${R}" \
      "${C5}██║  ██║   ██║   ██║  ██║██║  ██║██║ ╚████║╚██████╗${R}" \
      "${C6}╚═╝  ╚═╝   ╚═╝   ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═══╝ ╚═════╝${R}"
  else
    printf '%s\n' \
      "${C2}░█▀▄░█░█░█░█░█▀█░█▀█░█▀▀${R}" \
      "${C4}░█▀▄░░█░░█▀█░█▀█░█░█░█░░${R}" \
      "${C6}░▀░▀░░▀░░▀░▀░▀░▀░▀░▀░▀▀▀${R}"
  fi
  echo
  echo "${B}${W}  Hey, I'm RyHanC.${R}"
  echo "${G}  Web developer and game maker.${R}"
  echo "${G}  I enjoy building and designing for the web.${R}"
  echo
}

head2() { echo "${B}${L}  $1${R}"; }
row() { printf '  %s%-15s%s%s%s\n' "$W" "$1" "$R" "$G$2" "$R"; }
kv() { printf '  %s%-9s%s%s%s\n' "$W" "$1" "$R" "$G$2" "$R"; }

portfolio() {
  head2 "GAMES ${G}all free"
  row "Sekolah Angker" "horror, Indonesian ghosts"
  row "Shift Malam" "horror, minimarket night shift"
  row "Pocket Vale" "3D village and quest game"
  row "" "pocket-vale.sbs"
  echo
  head2 "WEBSITES"
  row "Remove BG" "removebg.sbs"
  row "CV Builder" "cvbuilder.sbs"
  row "CGStore" "cgstore.shop"
  row "Gecha Living" "online store"
  echo
  head2 "DISCORD BOT"
  row "RyHanC Bot" "AI and shop tools for Discord"
  row "" "ryhanc-dashboard.vercel.app"
  echo
  echo "${G}  Downloads and trailers: ${A}${SITE}${R}"
}

contact() {
  head2 "CONTACT"
  kv "web" "$SITE"
  kv "email" "$EMAIL"
  kv "github" "github.com/RayHanC4-Lua"
  kv "discord" "kopi_kapalanxiety"
  kv "roblox" "@nepion3431"
  kv "codm" "6836648604778627073"
  kv "support" "trakteer.id/areeyhanc"
}

services() {
  head2 "SERVICES"
  row "Websites" "plain JavaScript, Supabase, Vercel"
  row "" "fast and simple on a phone"
  row "Discord bot" "Premium Rp30.000/server/month"
  row "Tuta Studio" "Roblox UI kits for clubs"
  row "" "tuta.ryhanc.wtf"
  row "Shift Malam" "task marker code Rp17.000 or \$1"
  echo
  echo "${W}  Interested in working together?${R}"
  echo "${G}  Email ${A}${EMAIL}${R}"
}

tor() {
  head2 "TOR"
  echo "  ${A}${ONION}${R}"
  echo
  echo "${G}  Open it in Tor Browser, or from Termux:${R}"
  echo "  ${W}torsocks curl http://${ONION}/banner${R}"
}

sitecheck() {
  head2 "SITE CHECK"
  echo "${G}  Passive security check for a public website.${R}"
  echo
  read -r -p "  ${W}domain:${R} " d
  d="${d#http://}"; d="${d#https://}"; d="${d%%/*}"
  if [[ ! "$d" =~ ^[A-Za-z0-9.-]+\.[A-Za-z]{2,}$ ]]; then
    echo "${G}  That does not look like a domain.${R}"
    return
  fi
  if command -v curl >/dev/null 2>&1; then
    curl -sL "https://ryhanc.wtf/scan/$d"
  else
    echo "${G}  Install curl, or run:${R}"
    echo "  ${W}curl -L ryhanc.wtf/scan/$d${R}"
  fi
}

tool() {
  if ! command -v curl >/dev/null 2>&1; then
    echo "${G}  Install curl first: pkg install curl${R}"
    return
  fi
  if [ $# -ge 2 ]; then
    printf '%s' "$2" | curl -sL -H "Content-Type: text/plain" --data-binary @- "https://ryhanc.wtf/$1"
  else
    curl -sL "https://ryhanc.wtf/$1"
  fi
}

asktext() {
  read -r -p "  ${W}$1:${R} " t
  [ -n "$t" ]
}

tools() {
  head2 "DEV TOOLS"
  echo "  ${L}a${R}  QR code from text"
  echo "  ${L}b${R}  My public IP"
  echo "  ${L}c${R}  Random password"
  echo "  ${L}d${R}  Status of RyHanC sites"
  echo "  ${L}e${R}  Hash text (md5, sha1, sha256, sha512)"
  echo "  ${L}f${R}  Base64 encode"
  echo "  ${L}g${R}  Base64 decode"
  echo "  ${L}h${R}  Decode a JWT"
  echo
  read -r -p "  ${W}tool:${R} " k
  echo
  case "$k" in
    a|A) asktext "text" && tool qr "$t" ;;
    b|B) tool ip ;;
    c|C) read -r -p "  ${W}length (8-128, Enter for 20):${R} " n
         if [[ "$n" =~ ^[0-9]+$ ]]; then tool "pass/$n"; else tool pass; fi ;;
    d|D) tool status ;;
    e|E) asktext "text" && tool hash "$t" ;;
    f|F) asktext "text" && tool base64/encode "$t" ;;
    g|G) asktext "base64" && tool base64/decode "$t" ;;
    h|H) asktext "token" && tool jwt "$t" ;;
    *) echo "${G}  Pick a to h.${R}" ;;
  esac
}

openurl() {
  if command -v termux-open-url >/dev/null 2>&1; then termux-open-url "$1"
  elif command -v xdg-open >/dev/null 2>&1; then xdg-open "$1" >/dev/null 2>&1
  elif command -v open >/dev/null 2>&1; then open "$1"
  else echo "${G}  Open this link: ${A}$1${R}"
  fi
}

pause() {
  echo
  read -r -p "${G}  Press Enter to go back${R} " _
}

menu() {
  echo "${G}  ---------------------------------------------${R}"
  echo "  ${L}1${R}  Portfolio"
  echo "  ${L}2${R}  Contact"
  echo "  ${L}3${R}  Services"
  echo "  ${L}4${R}  Onion address"
  echo "  ${L}5${R}  Site security check"
  echo "  ${L}6${R}  Dev tools"
  echo "  ${L}7${R}  Open ryhanc.wtf"
  echo "  ${L}0${R}  Exit"
  echo
}

if [ ! -t 0 ] || [ ! -t 1 ]; then
  banner
  contact
  echo
  tor
  echo
  exit 0
fi

while true; do
  printf '\e[2J\e[H'
  banner
  menu
  read -r -p "  ${W}ryhanc@terminal:~\$${R} " pick || break
  echo
  case "$pick" in
    1) portfolio; pause ;;
    2) contact; pause ;;
    3) services; pause ;;
    4) tor; pause ;;
    5) sitecheck; pause ;;
    6) tools; pause ;;
    7) openurl "$SITE"; pause ;;
    0|q|Q|exit) echo "${G}  Thanks for stopping by.${R}"; echo; break ;;
    *) echo "${G}  Pick 0 to 7.${R}"; sleep 1 ;;
  esac
done
