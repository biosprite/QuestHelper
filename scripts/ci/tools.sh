#!/bin/sh
# Downloads stylua and lua-language-server for this machine's architecture.
set -e
case "$(uname -m)" in
  x86_64) LUALS_ARCH=x64 STYLUA_ARCH=x86_64 ;;
  aarch64 | arm64) LUALS_ARCH=arm64 STYLUA_ARCH=aarch64 ;;
  *) echo "no stylua/lua-language-server build for $(uname -m)"; exit 1 ;;
esac

curl -fsSL -o luals.tar.gz "https://github.com/LuaLS/lua-language-server/releases/download/$LUALS_VERSION/lua-language-server-$LUALS_VERSION-linux-$LUALS_ARCH.tar.gz"
curl -fsSL -o stylua.zip "https://github.com/JohnnyMorganz/StyLua/releases/download/$STYLUA_VERSION/stylua-linux-$STYLUA_ARCH-musl.zip"
mkdir -p luals && tar -xzf luals.tar.gz -C luals
unzip -q -o stylua.zip
echo "stylua $STYLUA_VERSION and lua-language-server $LUALS_VERSION for $(uname -m)"
