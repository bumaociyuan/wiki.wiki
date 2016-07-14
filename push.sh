#!/bin/bash

git submodule foreach 'git add . && git commit -mzx && git push'

git add -A
git commit -mzx
git push
