# WeGo Typst Template

WeGo Robotics 기술 문서 및 교재 제작을 위한 [Typst](https://typst.app) 템플릿입니다.

## 시작하기

### 1. 이 템플릿으로 새 레포 만들기

GitHub에서 **"Use this template"** 버튼을 클릭하여 새 레포지토리를 생성합니다.

### 2. 의존 패키지 확인

`template/main.typ`은 아래 Typst 패키지를 사용합니다. Typst가 자동으로 다운로드합니다.

| 패키지 | 버전 | 용도 |
|--------|------|------|
| codly | 1.3.0 | 코드 블록 스타일링 |
| codly-languages | 0.1.1 | 언어별 코드 하이라이팅 |
| mmdr | 0.1.0 | Mermaid 다이어그램 |
| oxdraw | 0.1.0 | 도형 그리기 |

### 3. 빌드

```bash
typst compile template/main.typ
```

또는 실시간 미리보기:

```bash
typst watch template/main.typ
```

---

## 제공 컴포넌트

### 알림 박스

```typst
#note(name: "참고 제목")[내용]
#caution[경고 내용]
#keypoint(name: "핵심")[내용]
#attention(name: "주의")[내용]
```

| 함수 | 색상 | 용도 |
|------|------|------|
| `#note(name:)` | 주황 | 참고/설명 |
| `#caution[]` | 빨강 | 경고 |
| `#keypoint(name:)` | 파랑 | 핵심 포인트 |
| `#attention(name:)` | 주황 | 주의 |

### 코드 박스

```typst
#codebox(title: [파일명 - `example.py`])[
```python
print("Hello")
```
]

// 특정 줄 번호부터 시작
#codebox(title: [파일명], stidx: 10)[
```python
...
```
]
```

### 터미널 출력

```typst
#terminal[
```
$ command output
```
]
```

### 테이블

```typst
#wego_table(
  columns: (auto, 1fr, 1fr),
  caption: [테이블 제목],
  [*헤더1*], [*헤더2*], [*헤더3*],
  [값1], [값2], [값3],
)
```

### 인라인 강조

```typst
본문에서 #hi[중요한 내용]을 강조합니다.
```

### 가로 라벨 박스

```typst
#horibox("TIP", rgb("#4CAF50"))[내용]
#horibox("NOTE", rgb("#2196F3"))[내용]
#horibox("WARNING", rgb("#FF5722"))[내용]
```

### book() 주요 옵션

```typst
#show: book.with(
  title: "문서 제목",
  subtitle: "부제목",
  author: "저자명",
  main-color: rgb("#6200EE"),  // 메인 컬러
  lang: "ko",                  // 언어 (ko, en, ...)
  paper-size: "a4",
  cover: image("assets/cover.svg"),
  part-style: 0,               // 파트 스타일 (0 또는 1)
)
```

---

## 프로젝트 구조

```
wego-typst-template/
├── lib/
│   ├── lib.typ          # 라이브러리 진입점 (크기/상태 변수, book() 함수)
│   ├── wego_lib.typ     # WeGo 커스텀 컴포넌트
│   ├── wego_style.typ   # 헤딩 스타일
│   ├── my-outline.typ   # 목차 커스터마이징
│   ├── my-index.typ     # 색인 기능
│   └── theorems.typ     # 수식/정리 환경
├── template/
│   └── main.typ         # 시작점 (여기서 작업)
├── fonts/               # 내장 폰트 (Lato, FiraCode, FiraMath)
└── typst.toml
```

---

## 라이선스

MIT License — WeGo Robotics
