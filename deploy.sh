#!/usr/bin/env bash
# 오늘의 연애 밸런스 & 썸 온도 테스트 — GitHub 공개 저장소 생성 + Pages 배포 스크립트
set -euo pipefail

OWNER="eodn0929-glitch"
REPO="love-balance-play"
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$DIR"

echo "== 1. GitHub 계정 확인 =="
gh api user --jq '"로그인 계정: @" + .login'

echo "== 2. 공개 저장소 확인/생성 =="
if ! gh repo view "$OWNER/$REPO" >/dev/null 2>&1; then
  gh repo create "$OWNER/$REPO" --public \
    --description "오늘의 연애 밸런스 & 썸 온도 테스트 (with 피클 AI) — 로그인 없는 공개 바이럴 웹게임" \
    --homepage "https://$OWNER.github.io/$REPO/" >/dev/null
  echo "저장소 생성 완료: $OWNER/$REPO"
else
  echo "기존 저장소 사용: $OWNER/$REPO"
fi

echo "== 3. 커밋 & 푸시 =="
if [ ! -d .git ]; then
  git init -b main >/dev/null
fi
git config user.name "eodn0929-glitch"
git config user.email "eodn0929-glitch@users.noreply.github.com"
git add -A
if ! git diff --cached --quiet; then
  git commit -m "오늘의 연애 밸런스 & 썸 온도 테스트: 공개 바이럴 웹게임 (피클 초대 링크 연결)" >/dev/null
fi
if ! git remote get-url origin >/dev/null 2>&1; then
  git remote add origin "https://github.com/$OWNER/$REPO.git"
fi
git branch -M main
git push -u origin main

echo "== 4. GitHub Pages 활성화 =="
if ! gh api "repos/$OWNER/$REPO/pages" >/dev/null 2>&1; then
  gh api -X POST "repos/$OWNER/$REPO/pages" \
    -f "source[branch]=main" -f "source[path]=/" >/dev/null
  echo "Pages 활성화 요청 완료 (main / root)"
else
  echo "Pages 이미 활성화됨"
fi
gh api "repos/$OWNER/$REPO/pages" --jq '{status: .status, html_url: .html_url, branch: .source.branch, path: .source.path}'

echo "== 5. 공개 URL 200 확인 =="
URL="https://$OWNER.github.io/$REPO/"
OK=0
for i in $(seq 1 30); do
  CODE="$(curl -s -o /dev/null -w '%{http_code}' -L --max-time 15 "$URL" || true)"
  echo "시도 $i/30 — HTTP $CODE — $URL"
  if [ "$CODE" = "200" ]; then OK=1; break; fi
  sleep 6
done
if [ "$OK" = "1" ]; then
  echo "배포 완료: $URL"
else
  echo "주의: 아직 200이 아닙니다. 몇 분 뒤 다시 확인해 보세요." >&2
  exit 1
fi
