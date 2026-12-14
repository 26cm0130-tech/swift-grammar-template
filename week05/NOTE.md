# week05 列挙型と switch

> **氏名：** 三浦崇志
> **最終更新：** 2026-12-14
> **AI利用レベル：** 演習は 2（生成コード可・4点セット必須）
> **リファレンス：** swift-grammar-code の `reference/05_enums.md`

---

いちばん大事だと思ったこと：

列挙型の仕組み

なぜ大事だと思ったか（自分の言葉で）：

スコープの範囲を確認しなければならないため。

短いコードの例：

```swift
enum Weather {
    case sunny
    case cloudy
    case rainy
} //ここでケース分け
let today = Weather.rainy
switch today {
case .sunny: print("晴れ")
case .cloudy: print("くもり")
case .rainy: print("雨")　//ここはswitchの中なので　雨
}
print(today)　//ここはswitchの外なのでrainy
switch today {
case .sunny: print("晴天")
case .cloudy: print("曇天")
case .rainy: print("雨天")//一度閉じたあとなので、変数を再使用できる。ここでは雨天
}
```

> 💡 生成AIの説明が難しいときは、聞き返しフレーズ集（AI利用ルール）を使って、たとえ話で・どの行かを示しながら、もう一度聞き直す。
