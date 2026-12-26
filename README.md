# DivergenceMeterClock

ダイバージェンスメーター風の時計アプリ（SwiftUI / iOS 17+）。
タップで数値が変わり、長押しで 1.048596 に戻ります。通信も権限も使いません。

## 未署名 IPA の作り方（SideStore 用）

このプロジェクトは Linux ではビルドできません。Mac 環境でビルドします。

### 方法A: GitHub Actions（おすすめ）

1. このフォルダの中身を GitHub のリポジトリに push する
2. GitHub の Actions タブで `Build unsigned IPA` を実行する
3. 完了したら Artifacts から `DivergenceMeterClock-unsigned-ipa` をダウンロードする
4. 中の `DivergenceMeterClock-unsigned.ipa` を iPhone の「ファイル」に保存する
5. SideStore > My Apps > + からその IPA を選ぶ
6. SideStore があなたの Apple ID で署名してインストールします

無料の Apple ID では、署名は7日間、同時に入れられるアプリは SideStore 自体を含めて3個までです。
期限前に SideStore で Refresh してください。

### 方法B: 自分の Mac

```sh
brew install xcodegen
xcodegen generate
open DivergenceMeterClock.xcodeproj
```

Xcode で実機を選んで実行するか、Archive してください。

## 注意

- これはファンメイドの時計です。公式作品の素材は使っていません。
- Bundle ID は `com.example.divergencemeterclock` です。必要なら `project.yml` で変更してください。
