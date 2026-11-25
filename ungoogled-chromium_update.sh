#!/usr/bin/env bash
workFolder=/c/Apps
targetDir=ungoogled-chromium
url1=https://github.com/ungoogled-software/ungoogled-chromium-windows/
url2=tags
url3=releases/download/
url4=/ungoogled-chromium_
url5=_windows_x64.zip
url6=https://github.com/ungoogled-software/ungoogled-chromium-windows/releases
regex='(?<=href="/ungoogled-software/ungoogled-chromium-windows/releases/tag/)([^"]+)(?=")'
regex2='(?<=href="/ungoogled-software/ungoogled-chromium-windows/releases/tag/)[^"]{0,20}(?=")'

pwdFolder=$(pwd)/
cd "$workFolder" || exit
#version=$(curl -s "$url1$url2" | grep -Po "$regex" | head -1)
version=$(curl -s "$url6" | grep -Po "$regex2" | head -1)
curl -LO "$url1$url3$version$url4$version$url5"
echo -e "\n$version"
fileName="$targetDir"_"$version"_windows_x64
unzip -qo "$fileName".zip
mkdir -p "$targetDir"
rm -rf "$targetDir"/*
mv "$fileName"/* "$targetDir"
rm -r "$fileName" "$fileName".zip
cd "$pwdFolder" || exit