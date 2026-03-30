
// 헤딩(제목)의 깊이가 3단계(1.1.1.)까지만 번호를 매기고, 4단계부터는 번호를 생략
#set heading(numbering: (..nums) => {
  if nums.pos().len() < 4 {
    numbering("1.", ..nums)
  }
})
