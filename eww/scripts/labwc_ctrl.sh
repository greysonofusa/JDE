#!/bin/bash
case "$1" in
    "quit") wtype -M alt -k F4 -m alt ;;
    "force-quit") wtype -M win -M shift -k q -m shift -m win ;;
    "show-all") wtype -M win -M shift -k d -m shift -m win ;;
    "desktop") wtype -M win -k d -m win ;;
esac