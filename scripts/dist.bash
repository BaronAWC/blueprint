#!/usr/bin/env bash

cd "$(dirname $0)"
cd "$(git rev-parse --show-toplevel)"

if [[ $# -ne 1 || -z "$1" ]]; then
    printf 'Usage: %s <site-url>\n' "$0" >&2
    exit 2
fi

site_url="${1%/}"
if [[ ! "${site_url}" =~ ^https?://[^/?#]+(/[^?#]*)?$ ]]; then
    printf '%s: site URL must be an absolute HTTP(S) URL without a query or fragment\n' "$0" >&2
    exit 2
fi
while [[ "${site_url}" == */ ]]; do
    site_url="${site_url%/}"
done

tmpdir=

function cleanup {
    set +e
    [[ -n "${tmpdir}" ]] && rm -rf "${tmpdir}"
}

trap cleanup EXIT
set -ex

tmpdir="$(mktemp -d "${TMPDIR:-/tmp}/blueprint.XXXXXXXXXXXX")"
site="${tmpdir}/site"

export NODE_ENV=production

npm install . || exit 1

# TODO [#12] should lint before building

npx esbuild ./src/app --outdir="${tmpdir}" \
    --bundle \
    --global-name=App \
    --platform=browser \
    --minify \
    --loader:.bin=binary

npx sass ./src/style/index.scss "${tmpdir}/style.css" \
    --no-source-map \
    --style=compressed

npx ejs ./src/index.ejs --output-file "${tmpdir}/index.html" \
    --data-file ./package.json \
    --rm-whitespace --strict \
    "siteUrl=${site_url}"

mkdir -p "${site}/survey"
install -m 644 "${tmpdir}/app.js" "${site}/bundle.js"
install -m 644 "${tmpdir}/style.css" "${site}/style.css"
install -m 644 "${tmpdir}/index.html" "${site}/index.html"
install -m 644 "resources/icon/16x16.ico" "${site}/favicon.ico"
install -m 644 "resources/icon/160x160.png" "${site}/icon-md.png"
cat > "${site}/survey/index.html" <<'EOF'
<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8">
    <meta http-equiv="refresh" content="0;url=https://forms.gle/fV8hTspJm4DcJifS7">
    <title>Redirecting</title>
  </head>
  <body>
    <p>Redirecting to the <a href="https://forms.gle/fV8hTspJm4DcJifS7">survey</a>.</p>
  </body>
</html>
EOF

mkdir -p dist
cp -R "${site}/." dist/

