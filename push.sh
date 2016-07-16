#!/bin/bash

git submodule foreach 'git add . \
git commit -m "zx" \
git push || true'

git add -A
git commit -mzx
git push
