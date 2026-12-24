#!/data/data/com.termux/files/usr/bin/bash
set -e
cd "$(dirname "$0")"
echo "== MULTYPLAY CLIENTE ANDROID =="
if ! command -v node >/dev/null 2>&1; then
  pkg update -y
  pkg install -y nodejs-lts
fi
if ! command -v java >/dev/null 2>&1; then
  pkg install -y openjdk-21
fi
npm install
if [ ! -d android ]; then
  npx cap add android
fi
npx cap sync android
echo
echo "Projeto preparado."
echo "Para gerar o APK, abra android/ no Android Studio ou use o workflow do GitHub Actions incluído."
