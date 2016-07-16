#!/bin/bash

git submodule foreach '[[ ! -z $(git status -s) ]] &&  git add -A && git commit -mzx && git push || true'


git add -A
git commit -mzx
git push
