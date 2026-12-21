# 오늘의 연애 밸런스 & 썸 온도 테스트 (with 피클 AI)

로그인 없이 브라우저에서 바로 즐기는 공개 바이럴 웹게임입니다.
커뮤니티 계정 없이 검색·공유로 유입을 만들고, 결과 화면과 하단 배너의 피클 초대 링크로 가입 전환을 연결합니다.

- **공개 URL**: https://eodn0929-glitch.github.io/love-balance-play/
- **저장소**: https://github.com/eodn0929-glitch/love-balance-play (public)
- **GitHub Pages**: `main` 브랜치 `/` (root) · HTTPS 강제 · Deploy from a branch

## 구성

| 파일 | 역할 |
|---|---|
| `index.html` | 사이트 전체(HTML + CSS + JS + 한글 세리프 서브셋 폰트 내장). 외부 CDN 요청 없음 |
| `og-cover.png` | Open Graph / X 공유 미리보기 이미지 (1200×630) |
| `robots.txt` | 검색 크롤링 허용 + 사이트맵 위치 |
| `sitemap.xml` | 검색엔진용 사이트맵 |
| `deploy.sh` | 저장소 확인 → 푸시 → Pages 상태 확인 → 200 확인 자동화 |

## 모드

1. **연애 밸런스 월드컵 (8라운드)**
   - 카톡 답장 텀, 소개팅 웨이팅, 이성 친구와 단둘이 술, 전 애인 물건 정리 등 8개의 밸런스 질문
   - 3축(직진↔신중 · 열정↔쿨 · 계획↔즉흥) 점수로 8가지 연애 유형 중 하나를 판정
   - 애정 온도(°C), 축별 %, 천생연분·환장의 케미 궁합 %, 피클 AI 한 줄 코멘트, 결과 복사(클립보드 + URL)
2. **5초 썸 순발력 미니게임**
   - 5초 동안 화면에 뜨는 하트를 탭 → 잡은 하트 수·정확도·최대 콤보 기록
   - S(하트 10개 이상 & 정확도 75% 이상) / A(5개 이상) / B 랭크, 최고 기록은 브라우저에만 저장
   - 결과 복사(클립보드 + URL)

## 피클 초대 링크 바꾸기 (1줄)

`index.html`의 `CONFIG` 객체에서 `inviteUrl` 한 줄만 바꾸고 GitHub에 반영하면 됩니다.
(현재 연결값: `https://pickle.com/i/4ZJ48L7PGX64` — 결과 화면 CTA 카드와 하단 고정 배너 모두 새 탭으로 열립니다.)

```js
var CONFIG = {
  siteName: '오늘의 연애 밸런스 & 썸 온도 테스트',
  inviteUrl: 'https://pickle.com/i/4ZJ48L7PGX64',
  shareBaseUrl: 'https://eodn0929-glitch.github.io/love-balance-play/'
};
```

`inviteUrl`을 `'#invite-pending'`처럼 `#`으로 시작하는 값으로 두면 CTA 클릭 시 "피클 초대 링크 준비 중" 안내 모달이 대신 뜹니다.

## 배포 · 권한 메모

`bash web-promo/deploy.sh`는 계정 확인 → 저장소 확인 → 커밋/푸시 → Pages 상태 확인 → 공개 URL 200 확인까지 수행합니다.

- **저장소 생성·Pages 설정은 이미 완료**되어 있습니다(공개 저장소 `eodn0929-glitch/love-balance-play`, Pages `main / (root)`, HTTPS 강제).
- 현재 Pickle의 GitHub 앱 연결은 **선택한 저장소(SHE-training)만** 접근하도록 되어 있고 앱 권한에 `Administration`(저장소 생성)·`Pages`(API로 Pages 켜기)가 없습니다. 그래서 이번 첫 배포는 로그인된 GitHub 웹 화면으로 저장소 생성·파일 업로드·Pages 설정을 마쳤습니다.
- 앞으로 Pickle에서 `index.html`을 고쳐 바로 푸시(`deploy.sh`)하려면, GitHub → **Settings → Applications → Installed GitHub Apps → Pickle → Configure → Repository access** 에서 `love-balance-play`를 추가해 주세요. (Pages는 이미 켜져 있으므로 그 뒤로는 `deploy.sh`의 푸시만으로 재배포됩니다.)
- GitHub 연결이 풀렸다면 Pickle 앱에서 GitHub(`@eodn0929-glitch`)을 다시 연결한 뒤 실행하세요.

## 검색엔진 등록 메모 (사용자 선택)

사이트가 공개된 뒤 검색 유입을 원하면 아래 두 곳에 사이트맵을 제출하면 됩니다.

- Google Search Console: https://search.google.com/search-console (속성 추가 → `https://eodn0929-glitch.github.io/love-balance-play/` → `sitemap.xml` 제출)
- 네이버 서치어드바이저: https://searchadvisor.naver.com (사이트 등록 → 소유 확인 → `sitemap.xml` 제출)

## 개인정보

로그인·입력 폼·서버가 없습니다. 플레이 기록(최고 기록, 마지막 밸런스 결과)은 방문자의 브라우저 `localStorage`에만 저장됩니다.
