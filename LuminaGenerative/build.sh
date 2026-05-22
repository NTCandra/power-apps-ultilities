#!/bin/bash
# Build LuminaGenerative.msapp from source files
# Prerequisites: Power Platform CLI (pac) installed
# Install: https://aka.ms/PowerAppsCLI

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUTPUT="$SCRIPT_DIR/../LuminaGenerative.msapp"

echo "Building LuminaGenerative.msapp..."
pac canvas pack --msapp "$OUTPUT" --sources "$SCRIPT_DIR"

echo ""
echo "Build complete: $OUTPUT"
echo ""
echo "Next steps:"
echo "  1. Copy LuminaGenerative.msapp to your company machine"
echo "  2. Open Power Apps Studio (make.powerapps.com)"
echo "  3. Apps → Import canvas app → select LuminaGenerative.msapp"
echo "  4. After import, add Dataverse connection and map tables"
echo "  5. Wire Copilot Studio agent: Insert → Copilot → select your agent"
echo "  6. Wire Power Automate flow: Power Automate pane → Add flow"
