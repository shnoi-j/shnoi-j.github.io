#!/usr/bin/env bash
# 로컬 미리보기: tools/serve.sh  →  http://127.0.0.1:4000
# Chirpy는 Ruby 3.x 필요 → Homebrew ruby@3.4 를 이 스크립트 안에서만 사용
set -euo pipefail
cd "$(dirname "$0")/.."
export PATH="/opt/homebrew/opt/ruby@3.4/bin:$PATH"
bundle check >/dev/null 2>&1 || bundle install
exec bundle exec jekyll serve --livereload "$@"
