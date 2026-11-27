#!/bin/bash
# native-setup.sh's macOS version check for each kind of version string, without a Mac.
# Run: /bin/bash tools/macos/tests/macos-version.sh
set -euo pipefail
source "$(cd "$(dirname "$0")/.." && pwd)/native-binary.sh"

too_old() {
  if ! macos_too_old "$1"; then
    echo "FAIL: macOS '$1' was not called too old" >&2
    exit 1
  fi
}
supported() {
  if macos_too_old "$1"; then
    echo "FAIL: macOS '$1' was called too old" >&2
    exit 1
  fi
}

too_old 12.7.6
too_old 13.6
too_old 14
too_old 14.7.1
supported 15
supported 15.0
supported 15.5
supported 26.1
supported 27.3
# Leading zeros are decimal, not octal.
too_old 09.1
# Nothing readable: let the setup go on and the other checks speak.
supported ""
supported unknown
supported 15beta
echo "macos version: ok"
