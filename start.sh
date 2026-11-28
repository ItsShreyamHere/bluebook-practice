#!/bin/sh
cd "$(dirname "$0")"
lsof -ti :8777 | xargs kill 2>/dev/null
open http://localhost:8777 && python3 -m http.server 8777
