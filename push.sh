#!/bin/bash

git submodule foreach 'change=$(git status -s) && \ 
if [ ! -z $change ]
then \
git add . && \
git commit -m "zx" && \
git push \
fi \
|| true'

git add -A
git commit -mzx
git push
