#!/bin/bash

git pull
# git submodule update --init --recursive

# git submodule foreach 'git fetch origin master; git pull origin master || true'

git submodule update --remote --merge
