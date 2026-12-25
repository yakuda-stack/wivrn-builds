#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/settings.env"
export WIVRN_TAG="${1:?usage: build.sh v26.11}"
VERSION="${WIVRN_TAG#v}-0yakuda$PACKAGE_REVISION"
WORK="${WORK:-$ROOT/work}"
OUT="${OUT:-$ROOT/out}"
SRC="$WORK/wivrn"

rm -rf "$WORK"
mkdir -p "$WORK" "$OUT"
git clone -q --depth 1 --branch "$WIVRN_TAG" "$WIVRN_URL" "$SRC"
rm -rf "$SRC/debian"
cp -r "$ROOT/debian" "$SRC/debian"
cat > "$SRC/debian/changelog" <<TEXT
wivrn ($VERSION) trixie; urgency=medium

  * WiVRn $WIVRN_TAG for Debian 13 and LMDE 7.

 -- Yakuda <yakuda-stack@users.noreply.github.com>  $(date -R)
TEXT

cd "$SRC"
apt-get build-dep -y --no-install-recommends ./
dpkg-buildpackage --build=binary --no-sign

cp "$WORK/wivrn_${VERSION}_amd64.deb" "$OUT/wivrn-debian13-amd64.deb"
(cd "$OUT" && sha256sum wivrn-debian13-amd64.deb > SHA256SUMS)
dpkg-deb --info "$OUT/wivrn-debian13-amd64.deb"
dpkg-deb --contents "$OUT/wivrn-debian13-amd64.deb"
