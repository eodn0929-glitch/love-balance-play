#!/usr/bin/env bash
# 오늘의 연애 밸런스 & 썸 온도 테스트 — GitHub Pages 재배포 스크립트
# 저장소·Pages가 이미 있으면 변경분을 커밋·푸시하고 공개 URL 200을 확인합니다.
set -euo pipefail

OWNER="eodn0929-glitch"
REPO="love-balance-play"
URL="https://$OWNER.github.io/$REPO/"
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$DIR"

echo "== 1. GitHub 계정 확인 =="
gh api user --jq '"로그인 계정: @" + .login'

echo "== 2. 공개 저장소 확인/생성 =="
if ! gh repo view "$OWNER/$REPO" >/dev/null 2>&1; then
  if ! gh repo create "$OWNER/$REPO" --public \
      --description "오늘의 연애 밸런스 & 썸 온도 테스트 (with 피클 AI) — 로그인 없는 공개 바이럴 웹게임" \
      --homepage "$URL" >/dev/null 2>&1; then
    echo "API로 저장소를 만들 수 없습니다(Pickle GitHub 앱에 Administration 권한 없음)." >&2
    echo "GitHub 웹(github.com/new)에서 공개 저장소 $OWNER/$REPO 를 만든 뒤 다시 실행하세요." >&2
    exit 1
  fi
  echo "저장소 생성 완료: $OWNER/$REPO"
else
  echo "기존 저장소 사용: $OWNER/$REPO"
fi

echo "== 3. 커밋 & 푸시 =="
if [ ! -d .git ]; then git init -b main >/dev/null; fi
git config user.name "eodn0929-glitch"
git config user.email "eodn0929-glitch@users.noreply.github.com"
if ! git remote get-url origin >/dev/null 2>&1; then
  git remote add origin "https://github.com/$OWNER/$REPO.git"
fi
# 원격 이력(웹에서 만든 커밋 포함)에 로컬을 맞춘 뒤 변경분만 커밋한다.
git fetch origin main >/dev/null 2>&1 || true
if git rev-parse --verify origin/main >/dev/null 2>&1; then
  git reset --mixed origin/main >/dev/null 2>&1 || true
fi
git add -A
if ! git diff --cached --quiet; then
  git commit -m "사이트 업데이트 ($(date '+%Y-%m-%d %H:%M'))" >/dev/null
fi
git branch -M main
if ! git push -u origin main; then
  echo "푸시 실패: Pickle GitHub 앱 연결의 저장소 접근에 $OWNER/$REPO 가 포함돼 있는지 확인하세요." >&2
  echo "  GitHub → Settings → Applications → Installed GitHub Apps → Pickle → Configure → Repository access" >&2
  exit 1
fi

echo "== 4. GitHub Pages 상태 =="
if gh api "repos/$OWNER/$REPO/pages" >/dev/null 2>&1; then
  gh api "repos/$OWNER/$REPO/pages" --jq '"Pages 상태: \(.status) | \(.html_url) | \(.source.branch) \(.source.path) | https_enforced=\(.https_enforced)"'
else
  echo "Pages가 아직 꺼져 있습니다. GitHub 저장소 → Settings → Pages → Deploy from a branch → main / (root) → Save 로 켜 주세요."
fi

echo "== 5. 공개 URL 200 확인 =="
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
