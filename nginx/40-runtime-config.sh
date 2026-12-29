#!/bin/sh
set -eu

# Only expose the public API URL. JSON encoding preserves quotes and backslashes.
node -e 'console.log("window.__API_URL__ = " + JSON.stringify(process.env.API_URL || "") + ";")' > /tmp/runtime-config.js
