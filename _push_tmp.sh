#!/bin/bash
cd "C:/Users/JIMMYOU/WorkBuddy/20260508123729/drama-top500" || exit 1
GCM="C:/Users/JIMMYOU/.workbuddy/binaries/PortableGit/versions/1.2.0/mingw64/bin/git-credential-manager.exe"
TOKEN=$(echo -e "protocol=https\nhost=github.com\n" | "$GCM" get 2>/dev/null | grep '^password=' | cut -d= -f2-)
if [ -z "$TOKEN" ]; then
  TOKEN=$(printf "protocol=https\nhost=github.com\n\n" | "C:/Program Files/Git/bin/git.exe" -c credential.helper=wincred credential fill | grep '^password=' | cut -d= -f2-)
fi
echo "TOKEN_LEN=${#TOKEN}"
if [ -z "$TOKEN" ]; then echo "TOKEN_EMPTY"; exit 1; fi
GIT="C:/Program Files/Git/bin/git.exe"
"$GIT" add -A
"$GIT" commit -m "data: 每日更新 2026-12-25" || exit 1
"$GIT" -c credential.helper= -c http.postBuffer=524288000 push "https://x-access-token:${TOKEN}@github.com/jimou0018-ship-it/drama-top500.git" main
echo "PUSH_EXIT=$?"
