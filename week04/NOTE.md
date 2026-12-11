# week04 構造体とクラス、値型と参照型

> **氏名：** 三浦崇志
> 
> **最終更新：** 2026-12-11
> 
> **AI利用レベル：** 演習は 2（生成コード可・4点セット必須）
> **リファレンス：** swift-grammar-code の `reference/04_structs_classes.md`

---

## 1. 教材コードで読めたこと（3行）

いちばん大事だと思ったこと：Structは設計図であるということ
なぜ大事だと思ったか（自分の言葉で）：コードの仕組みを理解するため
短いコードの例：

```swift
struct Student {
    var name: String
    var score: Int
}
let taro = Student(name: "電子太郎", score: 82)
```
struct Student でStudentという設計図を作る。

その形式は　NameはStringで、ScoreはIntと決める。

let taro = Student(name: "電子太郎", score: 82)

でStudentに基づいて作るTaroに入れるデータの名前はname scoreで固定されているし、形式もStringとInt。

```swift
struct CD {
    var title: String
    var nedan: Int
}

let TOKYO = [
    CD(title: "A", nedan: 1000),
    CD(title: "B", nedan: 2000)
]

for cd in TOKYO {
    print("TOKYOでは、\(cd.title)は\(cd.nedan) 円です")
}

let INAKA = [
    CD(title: "A", nedan: 1500),
    CD(title: "B", nedan: 2500)
]

for cd in INAKA {
    print("INAKAでは、\(cd.title)は\(cd.nedan) 円です")
}

struct DVD {
    var title: String
    var nedan: Int
}

var DVD1 = DVD(title: "C", nedan: 1500)
var DVD2 = DVD(title: "D", nedan: 2500)

let TOKAI = [DVD1,DVD2]
for DVD in TOKAI {
    print("TOKAIでは、\(DVD.title)は\(DVD.nedan) 円です")
}

DVD1.nedan = 2200
DVD2.nedan = 3300

let KOTOU = [DVD1,DVD2]
for DVD in KOTOU {
    print("KOTOUでは、\(DVD.title)は\(DVD.nedan) 円です")
}
```

いちばん大事だと思ったこと：

クラスとストラクトの違い

なぜ大事だと思ったか（自分の言葉で）：

クラスを使う時…ショッピングカートの中身や、ゲームのキャラクターのステータスなど、一つのアプリの中で一つのデータを参照しなければならないときはこれを使わなければならない
ここでストラクトを使うと、違う画面でショッピングカートの中身を開くと、新たに生成されたコピーの空っぽの画面が表示されたりする。

短いコードの例：
```swift
// パターンA：struct の場合
struct Box { var count: Int }
var a = Box(count: 10)
var b = a
b.count = 99
print(a.count) // → 10（var b = aは、bというaのコピーが作られただけなので変わらない）

// パターンB：class の場合
class Box {
    var count: Int
    init(count: Int) { self.count = count }
}
var a = Box(count: 10)
var b = a
b.count = 99
print(a.count) // → 99（var b = aは、aと同じ1つの実体を共有しているため、bを変えるとaも変わる）
```

> 💡 説明が書けないときは、コードを声に出して説明してみる。話せたら、それがそのまま文章になります。
> 💡 「なぜ」が浮かばないときは、その行を消す・数字を変えると何が起きるか試す。挙動の違いが「なぜ」のヒントになります。
> 💡 生成AIの説明が難しいときは、聞き返しフレーズ集（AI利用ルール）を使って、たとえ話で・どの行かを示しながら、もう一度聞き直す。
