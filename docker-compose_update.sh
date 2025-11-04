#!/usr/bin/env bash
targetFolder=~/.docker/cli-plugins/
url1=https://github.com
url2=/docker/compose/tags/
url3=/docker/compose/releases/download/
url4=/docker-compose-windows-x86_64.exe
regex='(?<=href="/docker/compose/archive/refs/tags/)v(.+)(?=[.]zip")'

pwdFolder=$(pwd)/
cd $targetFolder || exit
urlVersionPart=$(curl -s $url1$url2 | grep -Po "$regex" | head -1)
curl -LO "$url1$url3$urlVersionPart$url4"
mv docker-compose-windows-x86_64.exe docker-compose.exe
cd "$pwdFolder" || exit