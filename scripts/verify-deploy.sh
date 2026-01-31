#!/bin/bash
if [ -f "backend/dist/index.js" ]; then
    echo "Backend compiled."
else
    echo "Backend build missing."
    exit 1
fi

if [ -f "contracts/artifacts/contracts/core/RemitStackVault.sol/RemitStackVault.json" ]; then
    echo "Contracts compiled."
else
    echo "Contracts build missing."
    exit 1
fi

echo "Verification successful."
