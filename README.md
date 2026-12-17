# kinam2.github.io

**성자의 옛길** · 붓다 담마 지혜로운 탐구 여정. Pure Dhamma(PD) 탐구 자료를 모아 공개하는 Jekyll 사이트의 저장소입니다.

- 공개 사이트: https://cloudshand.netlify.app/
- 배포: Netlify 프로젝트 `cloudshand` (https://app.netlify.com/projects/cloudshand/deploys)
- 브랜치: `master` — **이 저장소의 모든 커밋은 공개됩니다.** 공개하지 않을 초고는 Obsidian 등 개인 공간에 둡니다.

## 사이트 구조

```
대문 (/)  성자의 옛길 · 붓다 담마 지혜로운 탐구 여정 · 🔍
├─ 빠알리 문법        /pali/          ← _posts/ 중 topic: 빠알리 문법
├─ 와하라까 테로 법문  /waharaka/      ← _texts/waharaka/CD00x/
├─ 퓨어담마           /puredhamma/    ← _texts/puredhamma/<부문>/
├─ 경전해설           /sutta/         ← _texts/sutta/<Nikāya>/<모음>/ + _data/hub.yml의 sutta_html(독립 HTML)
├─ 탐구              /inquiry/       ← _posts/ 나머지 주제 + _data/library.yml(독립 HTML)
└─ 비유              /reflections/   ← _reflections/
```

- **대문**: 메뉴 앞 `›`(또는 이름 오른쪽 빈 곳)를 누르면 그 자리에서 펼치고 접습니다. 메뉴 **이름**을 누르면 같은 창에서 메뉴 페이지로 갑니다.
- **메뉴 페이지**: 목록이 모두 펼친 트리로 보이고, 첫 줄은 `제목 · 🔍 · 성자의 옛길`입니다. 오른쪽 **성자의 옛길**이 대문으로 가는 링크입니다.
- **글 페이지**: 첫 줄에 위치(예: `와하라까 테로 법문 › CD001`), 끝에 **‹ 이전 글 / 다음 글 ›**이 붙습니다. 순서는 같은 CD·같은 부문·같은 주제 안의 목록 순서이고, 비유는 날짜순입니다.
- **구독·검색엔진**: RSS(`/feed.xml`)에 여섯 메뉴의 새 글이 모두 실리고, `/sitemap.xml`·`/robots.txt`가 자동으로 만들어집니다. 글의 `summary`가 검색엔진 설명으로 쓰입니다.
- **옛 주소**: `/library/`(옛 자료실)는 대문으로 영구 이동(301)합니다. `/pd/`는 Obsidian Publish로 연결되지만 대문에서는 더 이상 쓰지 않습니다.

## 검색

- 대문의 돋보기는 여섯 메뉴 전체를, 메뉴 페이지의 돋보기는 그 메뉴 안만 찾습니다. 누른 자리에서 바로 검색되고, 결과는 메뉴별로 묶여 찾은 낱말이 강조됩니다.
- **제목·본문·검색 태그·keywords**를 찾습니다. 부호가 없어도 찾습니다(예: `sotapanna` → Sotāpanna).
- 검색 자료는 빌드할 때 `_plugins/site_search.rb`가 메뉴 페이지에 실린 글만 모아 `/search/<메뉴>.json`으로 만듭니다. 목록에 없는 글은 검색되지 않습니다.

## 파일 지도

```
_config.yml               사이트 제목·설명(탭 제목), 컬렉션(texts, reflections) 설정
_data/hub.yml             와하라까 CD·퓨어담마 부문·경전해설 Nikāya 정의와 경전해설 독립 HTML 목록. 글 목록은 자동 생성
_data/library.yml         탐구 메뉴의 독립 HTML 목록 (Pages CMS로 편집)
_posts/                   빠알리 문법·탐구 Markdown 글
_texts/waharaka/CD00x/    와하라까 테로 법문 본문
_texts/puredhamma/<부문>/  퓨어담마 번역 본문
_texts/sutta/<Nikāya>/<모음>/  경전해설 본문 (예: _texts/sutta/KN/Itivuttaka/NS-Iti1.md)
_reflections/             비유(단상)
html/, pdf/               독립 HTML·PDF 자료
index.md                  대문 (서브타이틀·검색 범위는 맨 위 YAML)
pali/ waharaka/ puredhamma/ sutta/ inquiry/ reflections/   메뉴 페이지 (index.html)
_includes/hub-section.html   메뉴별 목록 (대문과 메뉴 페이지가 함께 씀)
_includes/hub-style.html     트리 모양(›, 세로선) 스타일
_includes/hub-search.html    돋보기·검색창·결과 틀
_includes/page-nav.html      글 위치 표시와 이전/다음 글
_includes/library-catalog.html, library-row.html   _posts·library.yml 목록 생성
_layouts/landing.html     대문 틀        _layouts/library.html  메뉴·본문 페이지 틀
_layouts/text.html        와하라까·퓨어담마·경전해설 본문 틀
_layouts/post.html        _posts 글 틀    _layouts/reflection.html  비유 틀
_plugins/site_search.rb   검색 자료 생성
_plugins/hub_items.rb     _texts 글로 대문·메뉴 목록 자동 생성, summary → 검색엔진 설명
feed.xml                  RSS(Atom): 여섯 메뉴의 글 최근 100편 (요약 포함)
404.html                  없는 주소 안내 페이지
(sitemap.xml·robots.txt는 jekyll-sitemap이 자동 생성)
assets/hub-search.js      검색 동작
netlify.toml              주소 이동(/library/ → /, /pd/ → Obsidian Publish)
.pages.yml                Pages CMS 편집 화면 설정
```

## 배포

커밋하면 Netlify가 자동으로 빌드하지만 **공개 사이트에는 바로 반영되지 않습니다**(자동 공개 잠금).

1. [Deploys](https://app.netlify.com/projects/cloudshand/deploys)에서 맨 위 `master@<커밋>` 항목이 **completed**가 될 때까지 기다립니다.
2. 항목을 열고 **Open deploy preview**(`https://<배포ID>--cloudshand.netlify.app/`)로 미리 확인합니다.
3. 괜찮으면 **Publish deploy**를 누릅니다.

Publish 한 번에 크레딧 15가 듭니다. 여러 변경을 모아 커밋한 뒤 한 번만 Publish하는 것이 좋습니다.

## 글 추가와 목록 관리

### 빠알리 문법·탐구 글 (`_posts/`)

- `_posts/날짜-영문이름.md`에 공개 Markdown 글을 올리면 목록에 자동 등록됩니다. 글 맨 위 YAML에서 `title`, `topic`(또는 `주제`), `tags`, `keywords`, `library_order`(표시 순서)를 읽습니다.
- `topic: 빠알리 문법`이면 **빠알리 문법** 메뉴에, 그 밖의 주제는 **탐구** 메뉴의 주제별 묶음에 들어갑니다. 주제가 없으면 `미분류`에 표시합니다.
- `library_title`로 목록 제목만 바꿀 수 있습니다. 목록에서만 숨기려면 `library: false`를 씁니다. 이 설정은 글 자체를 비공개로 만들지 않습니다.
- 독립 HTML은 `_data/library.yml`에 등록합니다(아래 Pages CMS). Markdown 글을 이 파일에 중복 등록하지 않습니다.

### 와하라까 법문·퓨어담마 본문 (`_texts/`)

**파일 하나만 올리면 됩니다.** 대문·메뉴 목록, 이전/다음 글 순서, 검색, RSS, 사이트맵이 빌드할 때 자동으로 채워집니다(`_plugins/hub_items.rb`).

1. 본문 파일을 `_texts/waharaka/CD00x/CD00x-n.md` 또는 `_texts/puredhamma/<부문>/<부문>-번호.md`로 올립니다. 맨 위 YAML 예:

   ```yaml
   ---
   title: "집에 살며 Nibbāna를 보는 바른 길은?"   # 글 페이지 제목
   list_title: "집에 살며 Nibbāna를 보는 바른 길"  # 목록에 보일 짧은 제목(선택, 없으면 title)
   date: 2026-12-09                              # 올린 날짜. RSS 순서에 쓰임
   file_id: CD001-1                              # 목록 순서와 목록 제목 앞 번호
   section: waharaka                             # waharaka 또는 puredhamma
   group: CD001                                  # CD 번호 또는 퓨어담마 부문 코드(DE 등)
   summary: "한두 문장 요약"                      # 검색엔진 설명·RSS 요약으로 쓰임
   keywords:
     - "Sotāpanna"
   permalink: /waharaka/CD001-1/
   source_url: https://...                       # 선택. 퓨어담마 원문 주소
   source_title: "Dhamma Essentials – Introduction"  # 선택. 원문 링크에 보일 제목(없으면 주소)
   render_with_liquid: false
   ---
   ```

2. 목록 순서는 `file_id`의 번호 순서입니다(CD005-2 다음에 CD005-10). 목록에서만 빼려면 `hub: false`를 넣습니다.
3. 와하라까 메뉴는 Ⅰ 교학·Ⅱ 수행·Ⅲ 이해와 실천 › CD › 편 순서입니다. 새 CD는 `group`만 맞게 적으면 목록에 생기며, 세 분류 중 하나에 넣으려면 `_data/hub.yml`의 `waharaka`에 앨범 제목과 `category`를 등록합니다. 웹 사본에서는 각 편의 말미 ‘출처·편집 안내’를 빼고, 제목 아래의 출처 링크와 역주는 남깁니다. 퓨어담마 부문 이름은 `_data/hub.yml`의 `pd_parts`에 있습니다. 글이 없는 부문은 대문에 **준비 중 N개 부문** 한 줄로 묶여 보입니다.
4. **경전해설**은 `_texts/sutta/<Nikāya 약호>/<모음>/<file_id>.md`로 올리고 YAML에 `section: sutta`, `nikaya: Khuddaka Nikāya`, `sutta_collection: Itivuttaka`(모음이 없으면 생략), `file_id`, `list_title`, `note`(Obsidian 노트 이름), `permalink: /sutta/<file_id>/`를 적습니다. `group`은 쓰지 않습니다. 목록은 Nikāya(`_data/hub.yml`의 `sutta_nikayas` 순서) › 모음 › `file_id` 순으로 자동으로 생깁니다. 경전해설 본문은 `[[위키링크]]`를 그대로 두어도 됩니다: PD 노트는 원문 링크로, 사이트 안 글(`file_id`나 `note`가 같은 글)은 그 글로, `[[#제목]]`은 그 제목으로 바뀝니다. `file://` 경로와 내부 검증 속성(판정 등)은 반드시 지우고 올립니다. 독립 HTML 경전해설은 `html/`에 올리고 `_data/hub.yml`의 `sutta_html`에 한 줄 등록합니다.
5. Obsidian 노트에서 옮길 때는 `%% … %%` 주석, `[[위키링크]]`, `file://` 같은 내 컴퓨터 경로, HackMD 동기화 속성을 지우고 올립니다. **Obsidian에서 고쳐도 사이트에는 자동 반영되지 않습니다.** 다시 변환해 커밋해야 합니다.
6. **새 글과 갱신 글의 하이라이트:** Obsidian의 `==강조==`와 `==🟣색상 강조==`를 아이콘까지 원문 그대로 Markdown에 남깁니다. 수록하면서 아이콘을 삭제하거나 `<mark>`로 바꾸지 않습니다. Netlify 빌드 때 `_plugins/obsidian.rb`가 기본 강조와 6가지 색상 강조를 변환하며, `_includes/theme-mode.html`의 PD1 Obsidian 색상 설정으로 표시합니다. 아이콘은 GitHub 원본에만 남고 웹 본문에는 보이지 않습니다. 여섯 색의 색상값과 배경 불투명도는 별도로 관리합니다. 배경 불투명도는 Obsidian의 대표값이 아니라 PD1 `Style Settings → PD1 하이라이트`의 사용자 설정값을 `_includes/theme-mode.html`의 `--pd1-highlight-opacity`에 옮깁니다(현재 밝음 20%, 어두움 30%). 아이콘 없는 `==강조==`는 기본 연노랑을 유지합니다. Obsidian의 설정 변경은 웹에 자동 동기화되지 않으므로, 설정값이 바뀌면 CSS 변수 두 값을 갱신합니다. 강조 안의 굵게·기울임은 유지합니다. 갱신할 때에도 기존 파일 경로를 유지하고, 배포 미리보기에서 강조 색과 개수를 원본과 대조합니다.
7. **본문과 주석의 경계:** 새 글과 갱신 글의 주석은 본문에 `[^id]`로 연결하고, 본문 뒤에 `[^id]: 주석 내용`으로 둡니다. 기존 주석의 번호와 문구는 유지합니다. 웹에서는 주석 목록 앞에 구분선이 자동으로 생기므로 원고에 이를 따로 넣지 않습니다. 주석이 없는 글에는 표시되지 않습니다.

### HackMD로 글 고치기 (Push/Pull)

HackMD 노트가 GitHub 파일과 연결되어 있으면, 노트를 고친 뒤 Push 한 번으로 저장소 파일이 바뀝니다. 같은 파일을 덮어쓰므로 글 주소는 그대로입니다.

1. HackMD에서 노트를 고칩니다. 저장은 자동입니다.
2. 오른쪽 위 **시계 아이콘**(Share 왼쪽)을 눌러 **Versions and GitHub Sync** 창을 엽니다.
3. 창 아래쪽 **↑ Push**를 누릅니다. 커밋은 GitHub에서 곧바로 공개됩니다.
4. 아래 [배포](#배포)대로 미리보기를 확인하고 **Publish deploy**를 누릅니다.
5. 글 주소를 열고 새로고침해 바뀐 내용을 확인합니다. 그대로 보이면 `Cmd+Shift+R`로 강력 새로고침합니다.

창 아래쪽에 "This note is not linked with GitHub"가 보이면 아직 연결되지 않은 노트입니다. 처음 한 번만 **↑ Push to GitHub**를 눌러 아래처럼 지정합니다.

- Repository: `kinam2/kinam2.github.io`
- Branch: `master`
- File: `_posts/날짜-영문이름.md` 또는 `_texts/…/파일.md` (이미 올린 글이면 기존 파일 경로를 그대로 입력)

주의할 점

- 파일 이름을 바꾸지 않습니다. 날짜와 영문 이름이 글 주소가 되므로, 바꾸면 예전 링크가 끊깁니다.
- 노트 맨 위 YAML(`---`로 감싼 부분)을 지우지 않습니다. 지우면 대문 목록에서 빠집니다.
- 창 아래쪽 **+ Add badge**는 누르지 않습니다. 사이트 글 맨 위에 배지 그림이 생깁니다.
- 날짜는 오늘이나 그 이전으로 둡니다. 한국 시간 자정 직후처럼 UTC로 아직 전날일 때 그날 날짜로 올리면, 빌드 시각이 그 날짜에 이를 때까지 글이 숨겨집니다.
- 노트와 파일은 **하나씩 짝지어** 연결됩니다. 저장소 전체를 한꺼번에 연결하는 기능은 없습니다.
- HackMD 무료 플랜은 GitHub Push가 **한 달 20회**까지입니다(Prime 이상 무제한). 여러 번 고친 뒤 한 번에 Push합니다.
- 다른 경로(GitHub 업로드, Pages CMS 등)로 파일이 바뀌었을 수 있으면 **고치기 전에 Pull**부터 합니다. HackMD가 합치기 전 버전을 자동 저장합니다.
- 처음 Push할 때 줄바꿈 규칙을 바꾸라는 안내가 나오면, 한 번 Enter는 줄바꿈으로 치지 않는 쪽을 고릅니다(사이트 렌더링과 같게).
- HackMD 전용 문법(`:::info` 상자, `{%youtube …%}` 등)은 사이트에서 그대로 글자로 보입니다. 특히 `{% … %}`는 `_posts` 글의 빌드를 깨뜨릴 수 있으니 쓰지 않습니다.
- Push는 GitHub에 바로 공개되지만 사이트 반영은 [배포](#배포)의 **Publish deploy**를 눌러야 합니다.
- 와하라까·퓨어담마 본문은 Obsidian(PD1)에서 변환해 올린 것입니다. HackMD에서 고치기 시작하면 Obsidian 원고와 갈라지므로, 글마다 **원본을 어느 쪽에 둘지** 하나로 정합니다.

### Pages CMS 사용법

[HTML 자료실 목록 편집 열기](https://app.pagescms.org/kinam2/kinam2.github.io/master/file/library) · [공개 대문](https://cloudshand.netlify.app/)

Pages CMS는 독립 HTML의 **제목·주제·검색 태그·주소**를 편집합니다. HTML 본문을 바꾸는 도구는 아닙니다. 저장하면 `_data/library.yml`에 변경이 기록되고, [배포](#배포) 후 공개 사이트에 반영됩니다.

#### 기존 자료 수정

1. Pages CMS에서 **HTML 자료실 목록**을 열고 수정할 항목을 찾습니다.
2. 제목이나 주제를 고치거나, 항목 안의 **검색 태그 → Add an item**을 눌러 태그를 하나씩 입력합니다. 예: `MN 118`. 태그는 대문·메뉴 돋보기에서 검색되며 목록에 표시되지는 않습니다.
3. 오른쪽 위 **Save**를 누릅니다. 배포가 끝나면 공개 사이트에서 제목, 링크 또는 태그 검색 결과를 확인합니다.

#### 새 HTML 자료 등록

1. HTML 파일을 먼저 GitHub의 `html/` 폴더에 올립니다. 기존 HTML을 같은 주소에서 교체하는 경우에는 다시 등록하지 않아도 됩니다.
2. Pages CMS에서 **목록 맨 아래의 Add an item**을 눌러 새 자료를 만듭니다. 항목 안의 같은 버튼은 태그 추가용입니다.
3. **제목·주제·HTML 주소**를 입력합니다. 주소에는 사이트 전체 주소 대신 `/html/파일이름.html`처럼 `/`부터 적습니다. 기존 주제 아래에 넣으려면 주제 표기를 기존 항목과 일치시킵니다.
4. 필요한 검색 태그를 추가하고 **Save**를 누른 뒤, 공개 사이트에서 새 링크가 열리는지 확인합니다.

공개 Markdown 글은 기존대로 `_posts/`에서 자동 등록되므로 이 목록에 따로 추가하지 않습니다.

### 비유(단상) 글 올리기

[새 비유(단상) 바로 쓰기](https://app.pagescms.org/kinam2/kinam2.github.io/master/collection/reflections/new) · [공개 비유(단상) 목록](https://cloudshand.netlify.app/reflections/)

1. Pages CMS 왼쪽 메뉴에서 **비유 글**을 열고 오른쪽 위 **Add an entry**를 누릅니다. 위의 **새 비유(단상) 바로 쓰기** 링크로 들어가면 이 단계를 건너뛸 수 있습니다.
2. **제목**, **날짜**, **본문**을 입력합니다. 본문은 **Editor**에서 쓰거나 **Source**에서 Markdown으로 입력할 수 있습니다. 주제나 태그는 필요 없습니다.
3. 오른쪽 위 **Save**를 누릅니다. 글은 공개 GitHub 저장소의 `_reflections/`에 저장됩니다. 나중에 수정하려면 **비유 글** 목록에서 기존 글을 열어 고친 뒤 다시 **Save**를 누릅니다.
4. [배포](#배포)가 끝나면 **대문 → 비유**에서 제목이 최신순으로 표시되는지, 제목을 눌렀을 때 본문이 열리는지 확인합니다.

비유(단상)는 대문의 비유 메뉴와 검색에 포함됩니다. **Save**는 비공개 임시 저장이 아니므로, 공개하지 않을 초고는 Obsidian 등 개인 공간에 보관하세요.

### 대문 문구와 메뉴 바꾸기

- 탭 제목·검색엔진 설명: `_config.yml`의 `description` (탭에는 `성자의 옛길 | <description>`으로 보임)
- 대문 서브타이틀: `index.md` 맨 위 YAML의 `subtitle`
- 메뉴 순서·이름: `index.md`의 `<details>` 다섯 묶음. 메뉴를 더하면 메뉴 페이지(`<이름>/index.html`), `_includes/hub-section.html`의 `when` 갈래, `_plugins/site_search.rb`의 `SECTIONS`, `assets/hub-search.js`의 `names`를 함께 고칩니다.
- 대문 맨 아래 아이콘(RSS·Netlify 등): `_layouts/landing.html`의 `<footer>`
