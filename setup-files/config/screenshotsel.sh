#!/bin/sh
mkdir -p ~/Pictures/Screenshots && scrot ~/Pictures/Screenshots/Screenshot-%m-%d-%Y-%H%M%S.png --select --line mode=edge
