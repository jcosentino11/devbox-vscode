#!/usr/bin/env bash
set -uo pipefail

main() {
  command -v code >/dev/null || return 0
  local recommended="${DEVBOX_PROJECT_ROOT}/.vscode/extensions.json"
  local installed
  installed="$(code --list-extensions)"
  {
    printf '%s\n' mkhl.direnv nefrob.vscode-just-syntax
    [[ -f "${recommended}" ]] && sed 's#//.*##' "${recommended}" | grep -oE '"[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+"' | tr -d '"'
  } | sort -u | while read -r ext; do
    grep -qxi "${ext}" <<<"${installed}" || code --install-extension "${ext}" >/dev/null 2>&1
  done
  return 0
}

main "$@"
