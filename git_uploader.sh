#!/bin/sh

commands="
git push origin master
git push gitea master
"

echo "$commands" | while IFS= read -r cmd; do
    [ -z "$cmd" ] && continue
    $cmd
done
