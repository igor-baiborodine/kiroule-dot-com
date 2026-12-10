#!/usr/bin/env bash

# Hugo >= 0.171.2 needs Dart Sass to compile the theme's Sass files.
# The DART_SASS_VERSION variable is defined in the netlify.toml file.
# Add "$HOME/.local/dart-sass" to PATH after running this script.
set -e

archive="dart-sass-${DART_SASS_VERSION:?DART_SASS_VERSION is not set}-linux-x64.tar.gz"

mkdir -p "$HOME/.local"
curl -fsSLO "https://github.com/sass/dart-sass/releases/download/$DART_SASS_VERSION/$archive"
tar -C "$HOME/.local" -xf "$archive"
rm "$archive"
printf "installed dart-sass %s\n" "$("$HOME/.local/dart-sass/sass" --version)"
