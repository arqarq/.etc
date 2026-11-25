#!/usr/bin/env bash
workFolder=/c/Work/
url=https://download.docker.com/win/static/stable/x86_64/
regex="(?<=>)docker-\d(.+).zip(?=<\/a>)"

pwdFolder=$(pwd)/
cd $workFolder || exit
fileName=$(curl -s $url | grep -Po "$regex" | tail -1)
curl -O "$url$fileName"
unzip -qoj "$fileName" docker/docker.exe
rm "$fileName"
cd "$pwdFolder" || exit