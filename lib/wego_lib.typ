#import "lib.typ": *
#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.1": *
#import "@preview/mmdr:0.1.0": mermaid
#import "@preview/oxdraw:0.1.0": *

#show: codly-init.with()

#let caution(name: none, body) = {
  rect(
    fill: red.lighten(82%),
    stroke: red.darken(20%) + 1pt,
    radius: 4pt,
    inset: 12pt,
    width: 100%,
  )[
    #text(weight: "bold")[⚠️ 경고]
    #v(0.3em)
    #body
  ]
}

#let note(name: none, body) = {
  rect(
    fill: rgb("#fff3e0"),
    stroke: rgb("#ffcc80") + 1pt,
    radius: 4pt,
    inset: 12pt,
    width: 100%,
  )[
    #text(weight: "bold")[🔬 #name]
    #v(0.3em)
    #body
  ]
}

#let keypoint(name: "핵심 포인트", body) = {
  rect(
    fill: rgb("#e8f4fd"),
    stroke: rgb("#90caf9") + 1pt,
    radius: 4pt,
    inset: 12pt,
    width: 100%,
  )[
    #text(weight: "bold")[🔑 #name]
    #v(0.3em)
    #body
  ]
}

#let attention(name: "주의", body) = {
  rect(
    fill: rgb("#fff3e0"),
    stroke: rgb("#ffb74d") + 1pt,
    radius: 4pt,
    inset: 12pt,
    width: 100%,
  )[
    #text(weight: "bold")[⚠️ #name]
    #v(0.3em)
    #body
  ]
}

#let sourceFile(name: none, body) = {
  context{
    let language = language-state.at(here())
    let main-color = main-color-state.at(here())
    thmbox("Source",
    stroke: (left: 4pt + main-color.lighten(40%)),
    radius: 0em,
    inset: 0.65em,
    namefmt: x => [*--- #x.*],
    separator: h(0.2em),
    titlefmt: x => text(weight: "bold", x),
    fill: main-color.lighten(80%), 
    base_level: 1)(name:name, body)
  }
}

#let indent = pad.with(left: 1em)

#let table_align(x, y) = {
  if y == 0 or x == 0 {
    center + horizon // 헤더(y=0)와 1열(x=0)은 가운데 정렬
  } else {
    left + horizon   // 나머지는 왼쪽 정렬
  }
}

#let wego_table(
  columns: (auto,), 
  caption: none, 
  align: center + horizon, // 기본 정렬값 설정
  ..cells
) = {
  set text(size: 0.9em)
  
  figure(
    caption: caption,
    block(breakable: false, radius: 1pt, clip: true)[
      #table(
        columns: columns,
        inset: 7pt,
        align: align, // 인자로 받은 align 사용
        fill: (x, y) => if y == 0 { gray.lighten(80%) }, // 헤더 배경색
        stroke: 0.5pt + gray,
        ..cells
      )
    ]
  )
}

#let terminal(body) = {
  block(
    width: 100%,
    fill: gray.lighten(80%),
    inset: 10pt,
    radius: 4pt,
    breakable: false,
    // 텍스트 설정을 block 내부 전체에 적용
    {
      set text(fill: rgb("#000000"), font: "Courier New", size: 9pt)
      set par(justify: false)
      body
    }
  )
}

#let codebox(title: none, stidx: none, body) = {
  // stidx가 설정되어 있다면 offset 계산 (stidx - 1)
  let line-offset = if stidx != none { stidx - 1 } else { 0 }

  if title != none {
    codly(
      offset: line-offset,             // 줄 번호 오프셋 설정
      header: block(width: 100%, title), // 제목 내용
      header-cell-args: (
        fill: blue.lighten(80%),         // 헤더 배경색
        inset: (x: 10pt, y: 5pt),        // 헤더 안쪽 여백
        align: center,                   // 정렬
      )
    )
  } else {
    codly(
      offset: line-offset,                // 줄 번호 오프셋 설정
      header: none                       // 제목이 없으면 헤더 제거
    )
  }
  body 
}

// 강조 박스를 만드는 함수 정의
#let hi(content) = context {
  let main-color = main-color-state.at(here())
  box(
    fill: main-color.lighten(80%),
    radius: 3pt,
    inset: (x: 3pt, y: 0pt),
    outset: (y: 2.5pt),
  )[
    #text(fill: main-color.darken(20%), content)
  ]
}

#let horibox(name, color, body) = {
  block(
    stroke: 0.5pt + rgb("#dddddd"), 
    radius: 4pt, 
    clip: true, // 내부의 사각형들이 삐져나오지 않게 깎아줌
  )[#table(
    columns: (auto, 1fr),
    stroke: none,          // 기본 테두리 제거
    gutter: 0pt,           // 간격 없음
    column-gutter: 0pt,
    
    // 1. 왼쪽 파란색 칸
    table.cell(
      fill: color,
      inset: (x: 12pt, y: 14pt),
      align: horizon,
      // radius가 지원되지 않는 버전이라면 생략하거나 
      // 아래 팁의 block 방식으로 감싸세요.
    )[
      #text(fill: white, weight: "bold", size: 10pt)[#name]
    ],
    
    // 2. 오른쪽 설명 칸
    table.cell(
      stroke: (
        top: 0.5pt + rgb("#dddddd"),
        bottom: 0.5pt + rgb("#dddddd"),
        right: 0.5pt + rgb("#dddddd"),
        left: 0pt
      ),
      inset: 12pt,
      align: horizon,
    )[#body],
  )]
}

