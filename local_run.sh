#!/bin/bash

WATCH_MODE=false

for arg in "$@"; do
	case $arg in
	--watch)
		WATCH_MODE=true
		shift
		;;
	esac
done

if [ "$WATCH_MODE" = true ]; then
	echo "Starting in watch mode (requires cargo-watch)..."
	python3 -m http.server --directory dist 8000 &
	SERVER_PID=$!
	trap 'kill $SERVER_PID' EXIT

	cargo watch -w src -w data.toml -x 'run --release'
else
	echo "Running generator..."
	cargo run --release

	echo "Serving at http://localhost:8000"
	python3 -m http.server --directory dist 8000
fi
