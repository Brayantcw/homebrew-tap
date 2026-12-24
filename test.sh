#!/bin/sh
# Installs kroak from the last commit of this folder, and checks that it runs.
set -eu
cd "$(dirname "$0")"
brew tap brayantcw/tap "$PWD"
brew install brayantcw/tap/kroak
brew test brayantcw/tap/kroak
