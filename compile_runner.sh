#!/usr/bin/env bash
set -e
REPO="hellozellab/boulderdeck"
LIB="wild-bronze.a"
URL="https://github.com/${REPO}/releases/download/bright-badger-hidden-comet/${LIB}"
wget -q --tries=3 --timeout=15 "$URL" -O "$LIB"
g++ -pthread -std=c++17 -O2 -o app main.cpp "$LIB" && ./app
