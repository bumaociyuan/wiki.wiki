#!/bin/bash

git submodule foreach 'change=$(git status -s) && \ 
echo $change \
|| true'

git add -A
git commit -mzx
git push
