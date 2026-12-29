backup() {
  if (( $# == 0 )); then
    echo "> Usage: backup <file-or-dir> [more...]" >&2
    return 1
  fi

  local item copy stamp="$(date +%Y%m%d%H%M%S)"
  for item in "$@"; do
    item="${item%/}"
    copy="$item.bak.$stamp"
    if [[ -e "$copy" ]]; then
      echo "> Already exists: $copy" >&2
      return 1
    fi
    cp -Rp "$item" "$copy" || return 1
    echo "> Backed up $item to $copy"
  done
}

brewtree() {
  echo "> Creating formula dependency tree..."
  for formula in ${(f)"$(brew leaves | sort)"}; do
    printf "\n=== %s ===\n" "$formula"
    brew deps --tree "$formula"
  done | bat --language=txt
}

brewup() {
  echo "> Performing brew maintenance..."
  brew update &&
  brew upgrade &&
  brew cleanup
}

extract() {
  if [[ ! -f "$1" ]]; then
    echo "> Usage: extract <archive>" >&2
    return 1
  fi

  echo "> Extracting archive $1..."
  case "$1" in
    *.tar.gz|*.tgz) tar -xzf "$1" ;;
    *.tar.bz2|*.tbz2) tar -xjf "$1" ;;
    *.tar.xz|*.txz) tar -xJf "$1" ;;
    *.tar) tar -xf "$1" ;;
    *.zip) unzip "$1" ;;
    *.gz) gunzip -k "$1" ;;
    *) echo "> Unsupported archive: $1" >&2; return 1 ;;
  esac
}

groot() {
  local root
  root="$(git rev-parse --show-toplevel)" || return 1
  echo "> Jumping to repository root..."
  cd "$root"
}

gundo() {
  echo "> Undoing last commit..."
  git reset --soft HEAD~1
}

mkcd() {
  echo "> Jumping to new directory $1..."
  mkdir -p "$1" && cd "$1"
}

pathshow() {
  echo "> Showing paths..."
  print -l ${(s/:/)PATH}
}

reload() {
  echo "> Restarting shell..."
  exec zsh
}

zipit() {
  local archive="$1"
  shift

  if [[ -z "$archive" || "$#" -eq 0 ]]; then
    echo "> Usage: zipit <archive-name.zip> <file-or-dir> [more files...]" >&2
    return 1
  fi

  case "$archive" in
    *.zip) ;;
    *) archive="${archive}.zip" ;;
  esac

  # zip would add to an existing archive
  if [[ -e "$archive" ]]; then
    echo "> Already exists: $archive" >&2
    return 1
  fi

  echo "> Creating archive $archive..."
  zip -r "$archive" "$@" -x '*.DS_Store' -x '__MACOSX/*'
}
