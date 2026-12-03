# Paper Reading

논문 요약 블로그 — https://shnoi-j.github.io ([Chirpy](https://github.com/cotes2020/jekyll-theme-chirpy) 테마)

## 새 논문 요약 쓰기

```bash
tools/new-post.sh "Attention Is All You Need"            # slug 자동 생성
tools/new-post.sh "Some Paper Title" some-paper          # slug 직접 지정
```

`_posts/YYYY-MM-DD-<slug>.md` 가 템플릿(`_templates/paper-summary.md`)으로 만들어집니다.
내용을 채운 뒤 커밋·푸시하면 GitHub Actions가 1~2분 안에 배포합니다.

```bash
git add . && git commit -m "Add: <논문 제목>" && git push
```

- 그림: `assets/img/posts/<slug>/` 에 넣고 `![설명](/assets/img/posts/<slug>/fig1.png)`
- 수식: `$$ ... $$` (MathJax, 기본 켜짐)
- 분류: front matter의 `categories: [Paper Review, 분야]`, `tags: [...]`
- 쓰다 만 글은 `_drafts/` 에 두면 배포되지 않습니다.

## 로컬 미리보기 (선택)

Ruby 3.x 필요 (macOS 기본 Ruby 2.6은 너무 오래됨):

```bash
brew install ruby   # 안내에 따라 PATH 설정
bundle install
bundle exec jekyll serve   # http://127.0.0.1:4000
```
