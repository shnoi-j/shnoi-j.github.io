#!/usr/bin/env bash
# 사용법: tools/new-post.sh "논문 제목" [slug]
# 예시:   tools/new-post.sh "Attention Is All You Need" attention-is-all-you-need
set -euo pipefail
cd "$(dirname "$0")/.."

title="${1:?논문 제목을 입력하세요: tools/new-post.sh \"Paper Title\" [slug]}"
slug="${2:-$(echo "$title" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-|-$//g')}"
today="$(date +%Y-%m-%d)"
now="$(date '+%Y-%m-%d %H:%M:%S')"
file="_posts/${today}-${slug}.md"

[ -e "$file" ] && { echo "이미 존재합니다: $file"; exit 1; }

sed -e "s|PAPER_TITLE|${title//|/\\|}|g" -e "s|DATE_PLACEHOLDER|${now}|" _templates/paper-summary.md > "$file"
mkdir -p "assets/img/posts/${slug}"
echo "생성됨: $file"
echo "이미지 폴더: assets/img/posts/${slug}/"
