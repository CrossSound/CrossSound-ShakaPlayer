#!/bin/bash
# Helper script to copy built Shaka Player to CrossSound (SCSC)

SHAKA_DIST="dist/shaka-player.compiled.js"
CROSSSOUND_PATH="/c/Users/RedLintu16/Documents/SCSC/node_modules/shaka-player/dist/shaka-player.compiled.js"

if [ ! -f "$SHAKA_DIST" ]; then
  echo "Error: $SHAKA_DIST not found. Run build first:"
  echo "  python build/all.py"
  exit 1
fi

echo "Backing up original Shaka Player..."
cp "$CROSSSOUND_PATH" "$CROSSSOUND_PATH.backup-$(date +%Y%m%d-%H%M%S)"

echo "Copying SoundCloud-optimized Shaka Player to CrossSound..."
cp "$SHAKA_DIST" "$CROSSSOUND_PATH"

echo "Done! Restart CrossSound to test the changes."
echo ""
echo "Look for these log messages in console:"
echo "  [SC] Stall detected at ..."
echo "  [SC] Recovery 1/3: ..."
echo "  [SC] Jumping forward ..."
echo "  [SC] Gap detected at range edge: ..."
