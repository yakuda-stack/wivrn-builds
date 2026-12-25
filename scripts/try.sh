#!/usr/bin/env bash
set -euo pipefail

FOLDER="$(cd "${1:-out}" && pwd)"
TAG="${2:?usage: try.sh out v26.11}"
export DEBIAN_FRONTEND=noninteractive

fail() {
    echo "ERROR: $1" >&2
    exit 1
}

(cd "$FOLDER" && sha256sum -c SHA256SUMS)
apt-get -qq update
apt-get install -y "$FOLDER/wivrn-debian13-amd64.deb"
apt-get -qq install -y dbus > /dev/null

for file in /usr/bin/wivrn-server /usr/bin/wivrn-dashboard /usr/bin/wivrnctl $(dpkg -L wivrn | grep '\.so'); do
    answer="$(ldd "$file" 2>&1)" || true
    if grep 'not found' <<< "$answer"; then fail "$file misses libraries"; fi
done

for file in /usr/share/openxr/1/openxr_wivrn.json /usr/lib/systemd/user/wivrn.service; do
    [ -e "$file" ] || fail "$file is missing"
done
[ ! -e /etc/systemd/user/default.target.wants/wivrn.service ] || fail "wivrn.service starts by itself"
getcap /usr/bin/wivrn-server | grep -q cap_sys_nice || fail "wivrn-server has no CAP_SYS_NICE"

wivrn-server --version | tee /tmp/version.txt
grep -q "${TAG#v}" /tmp/version.txt || fail "wrong version"

code=0
QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software timeout 20 dbus-run-session -- wivrn-dashboard > /tmp/dashboard.txt 2>&1 || code=$?
cat /tmp/dashboard.txt
if grep -E 'is not installed|failed to load component|is not a type' /tmp/dashboard.txt; then fail "the dashboard misses QML modules"; fi
[ "$code" = 0 ] || [ "$code" = 124 ] || fail "the dashboard stopped with code $code"

apt-get remove -y wivrn > /dev/null
[ ! -e /usr/bin/wivrn-server ] || fail "wivrn-server is still there"
echo "OK: $(. /etc/os-release && echo "$PRETTY_NAME")"
