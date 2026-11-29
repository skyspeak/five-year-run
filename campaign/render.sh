#!/bin/zsh
# Renders each creative in creatives.html to a PNG at its exact social size.
cd "$(dirname "$0")"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
mkdir -p images
for spec in "c1 1080 1350 feed-so-whats-next" "c2 1080 1350 feed-1000-versions" "c3 1080 1920 story-dinner-bingo" "c4 1080 1350 feed-three-lives" "c5 1080 1920 story-show-them" "og 1200 630 og-holidays" "g1 1080 1350 gyp-feed-whos-paying" "g2 1080 1920 gyp-story-pay-vs-charge" "g3 1080 1350 gyp-feed-deadlines" "j1 1080 1350 joint-feed-two-answers"; do
  set -- ${=spec}
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=1 \
    --virtual-time-budget=4000 --window-size=$2,$3 --screenshot="$PWD/images/$4.png" \
    "file://$PWD/creatives.html#$1" >/dev/null 2>&1
  echo "images/$4.png"
done
