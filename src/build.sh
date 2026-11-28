#!/bin/sh
# src/app.html -> ../index.html (bağımsız site sürümü) ve ../sw.js
cd "$(dirname "$0")"
V=$(date +%Y%m%d%H%M)
{
cat <<'HEAD'
<!doctype html>
<html lang="tr">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover,user-scalable=no">
<meta name="apple-mobile-web-app-capable" content="yes">
<meta name="mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-status-bar-style" content="black-translucent">
<meta name="apple-mobile-web-app-title" content="Çizim Defteri">
<meta name="theme-color" content="#14171b">
<link rel="manifest" href="manifest.webmanifest">
<script>window.APP_V='__V__'</script>
<link rel="apple-touch-icon" href="apple-touch-icon.png">
<link rel="icon" type="image/png" href="icon-192.png">
<style>body{margin:0;font-family:system-ui,-apple-system,sans-serif;overscroll-behavior:none}img{max-width:100%}#gallery{padding-top:env(safe-area-inset-top,0px)}@media (max-width:900px){#gallery{padding-top:0}.side{padding-top:calc(14px + env(safe-area-inset-top,0px))}}</style>
</head>
<body>
HEAD
cat app.html
echo '</body></html>'
} > ../index.html
sed -i "s/__V__/$V/" ../index.html
sed "s/__V__/$V/" sw.template.js > ../sw.js
echo "built $V"
