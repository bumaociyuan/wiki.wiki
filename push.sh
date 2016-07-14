#!/bin/bash

git submodule foreach 'git add . && git commit -mzx && git push && exit 0'

git add -A
git commit -mzx
git push
