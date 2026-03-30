#import "../lib/wego_lib.typ": *
#import "../lib/wego_style.typ": *
#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.1": *

#show: codly-init.with()
#codly(languages: codly-languages)

// 문서 설정
#show: book.with(
  title: "문서 제목",
  subtitle: "부제목",
  date: datetime.today,
  author: "저자명",
  // cover: image("assets/cover.svg"),        // 표지 이미지 (선택)
  // image-index: image("assets/cover.png"),  // 목차 페이지 이미지 (선택)
  main-color: rgb("#6200EE"),                 // 메인 컬러
  lang: "ko",
  paper-size: "a4",
  part-style: 0,
  copyright: [
    COPYRIGHT ⓒ WeGo Robotics Co., Ltd. All Rights Reserved.
    #link("https://wego-robotics.com/")
  ],
)

// ──────────────────────────────────────────
// 본문 시작
// ──────────────────────────────────────────

= 첫 번째 챕터

== 1.1 소개

본 문서는 WeGo Typst 템플릿을 사용하여 작성되었습니다.

=== 1.1.1 주요 컴포넌트

아래는 제공되는 주요 컴포넌트입니다.

==== 알림 박스

#note(name: "참고")[
  `#note(name: "제목")` 을 사용하여 참고 박스를 만들 수 있습니다.
]

#caution[
  `#caution[]` 을 사용하여 경고 박스를 만들 수 있습니다.
]

#keypoint(name: "핵심 포인트")[
  `#keypoint(name: "제목")` 을 사용하여 핵심 포인트 박스를 만들 수 있습니다.
]

#attention(name: "주의")[
  `#attention(name: "제목")` 을 사용하여 주의 박스를 만들 수 있습니다.
]

==== 코드 박스

#codebox(title: [예제 코드 - `hello.py`])[
```python
def hello():
    print("Hello, WeGo!")

hello()
```
]

==== 터미널 출력

#terminal[
```
$ python hello.py
Hello, WeGo!
```
]

==== 테이블

#wego_table(
  columns: (auto, 1fr, 1fr),
  caption: [예제 테이블],
  [*번호*], [*항목*], [*설명*],
  [1], [항목 A], [설명 A],
  [2], [항목 B], [설명 B],
)

==== 강조 텍스트

본문에서 #hi[중요한 내용]을 강조할 때 `#hi[]`를 사용합니다.

==== 가로 박스

#horibox("TIP", rgb("#4CAF50"))[
  `#horibox("라벨", 색상)[]` 으로 색상 라벨이 붙은 박스를 만들 수 있습니다.
]

== 1.2 다음 챕터로

챕터를 추가하려면 `= 챕터 제목` 으로 새 섹션을 시작하세요.
