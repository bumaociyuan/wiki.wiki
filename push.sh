#!/bin/bash

git submodule foreach 'git add . && git commit -mzx && git push || true'

git add -A
git commit -mzx
git push
