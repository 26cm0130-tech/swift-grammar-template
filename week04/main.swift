// week04: 構造体とクラス
// このプログラムは、名前と点数のような「いくつかの値」を1つにまとめて扱う書き方を練習します。
//
// 使い方
//   1. week04 のプロジェクト Swift_week04 の main.swift を開く
//   2. 中身をすべて消し、このファイルの内容を貼り付ける
//   3. ⌘R で実行する。最初の行に「OK  Swift 6 の言語モード」が出れば準備完了
//   4. 授業で打つコードは、いつも一番下に足していく

// MARK: - チェック関数（毎週の教材コードの先頭に、これと同じものが入っています）

func check(_ name: String, _ condition: Bool) {
    print(condition ? "OK  \(name)" : "NG  \(name)")
}

// MARK: - 言語モードの確認（最初の行が NG なら、Build Settings の Swift Language Version を Swift 6 にしてください）

#if swift(>=6.0)
let isSwift6 = true
#else
let isSwift6 = false
#endif
check("Swift 6 の言語モード", isSwift6)

// MARK: - ここから下に、授業で打つコードを足していきます

struct Student {
    var name: String
    var score: Int
}
let taro = Student(name: "電子太郎", score: 82)
print("\(taro.name)は \(taro.score) 点です")   // 電子太郎は 82 点です

let record = (name: "電子太郎", score: 82)
print(record.name)
print(record.score)

let record2 = (name: "電子花子", score: 55)
print(record2.score)

struct Student2 {
    var name: String
    var score: Int
}

let taro2 = Student2(name: "電子太郎2", score: 822)
print("\(taro2.name)は \(taro2.score) 点です")

let hanako = Student(name: "電子花子", score: 55)
print("\(hanako.name)は \(hanako.score) 点です")

let students = [
    Student(name: "電子花子", score: 55),
    Student(name: "山田一郎", score: 91),
]
for student in students {
    print("\(student.name)は \(student.score) 点です")
}

struct Subject {
    var title: String
    var hours: Int
}
let grammar = Subject(title: "Swift", hours: 120)
print(grammar.title,grammar.hours)

struct Item {
    var name: String
    var price: Int
}
let pen = Item(name: "ボールペン", price: 120)
print("\(pen.name)は\(pen.price) 円です")

struct Book {
    var title: String
    var pages: Int
}
let book = Book(title: "Swift入門", pages: 320)
print("\(book.title)は\(book.pages) ページです") 




struct CD {
    var title: String
    var nedan: Int
}

let TOKYO = [
    CD(title: "A", nedan: 1000),
    CD(title: "B", nedan: 2000)
]

let INAKA = [
    CD(title: "A", nedan: 1500),
    CD(title: "B", nedan: 2500)
]

for cd in TOKYO {
    print("TOKYOでは、\(cd.title)は\(cd.nedan) 円です")
}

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
