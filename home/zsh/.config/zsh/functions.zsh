# every function: check arguments first, print "> Usage: ..." or errors to
# stderr and return 1, then say what it is about to do with "> ...".

awsp() {
  local profile
  profile="$(aws configure list-profiles | fzf --query="${1:-}" --select-1)" || return 1
  echo "> Switching to AWS profile $profile..."
  export AWS_PROFILE="$profile"
}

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
    echo "> Backing up $item to $copy..."
    cp -Rp "$item" "$copy" || return 1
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

dsh() {
  local id
  id="$(docker ps --format '{{.ID}}  {{.Names}}  {{.Image}}' | fzf --query="${1:-}" --select-1)" || return 1
  echo "> Opening a shell in ${${=id}[2]}..."
  docker exec -it "${id%% *}" sh -c 'command -v bash >/dev/null && exec bash || exec sh'
}

extract() {
  if (( $# == 0 )); then
    echo "> Usage: extract <archive>" >&2
    return 1
  fi
  if [[ ! -f "$1" ]]; then
    echo "> No such file: $1" >&2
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

gclean() {
  echo "> Checking for branches whose remote branch is gone..."
  git fetch --prune || return 1

  local -a gone
  gone=(${(f)"$(git for-each-ref --format='%(refname:short) %(upstream:track)' refs/heads |
    awk '$2 == "[gone]" { print $1 }')"})
  if (( ! ${#gone} )); then
    echo "> No branches to delete"
    return 0
  fi

  echo "> Branches whose remote branch is gone:"
  local branch
  for branch in $gone; do
    git log -1 --format="  $branch: %h %s (%cr)" "$branch" --
  done

  # force delete, since squash merges don't count as merged
  if ! read -q "?> Delete them, including any unpushed commits? [y/N] "; then
    printf '\n'
    return 1
  fi
  printf '\n'
  git branch -D $gone
}

groot() {
  local root
  root="$(git rev-parse --show-toplevel)" || return 1
  echo "> Jumping to repository root..."
  cd "$root"
}

gsw() {
  local branch
  # symbolic refs such as origin/HEAD come out as empty lines, which awk drops
  branch="$(git for-each-ref --sort=-committerdate \
    --format='%(if)%(symref)%(then)%(else)%(refname)%(end)' refs/heads refs/remotes/origin |
    sd '^refs/(heads|remotes/origin)/' '' |
    awk 'NF && !seen[$0]++' |
    fzf --query="${1:-}" --select-1 \
      --preview 'git log --oneline --color=always -15 {} -- 2>/dev/null || git log --oneline --color=always -15 origin/{} --')" || return 1
  echo "> Switching to branch $branch..."
  git switch "$branch"
}

gundo() {
  echo "> Undoing last commit..."
  git reset --soft HEAD~1
}

mkcd() {
  if (( $# == 0 )); then
    echo "> Usage: mkcd <dir>" >&2
    return 1
  fi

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

whoport() {
  if [[ "$1" != <-> ]]; then
    echo "> Usage: whoport <port>" >&2
    return 1
  fi

  echo "> Checking port $1..."
  # without sudo, only your own processes show up
  lsof -nP -iTCP:"$1" -sTCP:LISTEN || {
    echo "> Nothing of yours is listening on port $1" >&2
    return 1
  }
}

zipit() {
  if (( $# < 2 )); then
    echo "> Usage: zipit <archive> <file-or-dir> [more...]" >&2
    return 1
  fi

  local archive="$1"
  shift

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
