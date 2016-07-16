#!/bin/bash

git submodule foreach '[ ! -z $(git status -s) ] &&  echo $change  || true'

git add -A
git commit -mzx
git push
