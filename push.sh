#!/bin/bash

git add -A
git commit -mzx
git push

git submodule foreach git add -A
git submodule foreach git commit -mzx
git submodule foreach git push
