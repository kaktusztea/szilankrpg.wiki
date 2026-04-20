#!/bin/bash
# Szilánk RPG wiki repo setup
# Klónozás után egyszer kell futtatni: ./setup.sh

git config core.hooksPath .githooks
echo "✔ Git hooks beállítva (.githooks/pre-commit)"
