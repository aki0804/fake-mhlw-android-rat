# ATT&CK for Mobileによる対応

| 技術 | 本件で根拠とすること | 限界 |
|---|---|---|
| [T1476 Deliver Malicious Application via Other Means](https://attack.mitre.org/techniques/T1476/) | 偽装ページからストア外のAPKへの誘導を観測。 | アクセスだけで導入は立証できない。 |
| [T1406.002 Software Packing](https://attack.mitre.org/techniques/T1406/002/) | 外殻や内部APKからの多段復元。 | ローダーの存在だけを機能の実行と扱わない。 |
| [T1453 Abuse Accessibility Features](https://attack.mitre.org/techniques/T1453/)、[T1417 Input Capture](https://attack.mitre.org/techniques/T1417/) | ユーザー補助サービスが画面ノードを扱い、入力由来オブジェクトに私有保存・引渡し経路がある。 | 実際の付与・入力の存在は端末依存。 |
| [T1418 Software Discovery](https://attack.mitre.org/techniques/T1418/)、[T1533 Data from Local System](https://attack.mitre.org/techniques/T1533/) | 可視アプリの一覧、共有画像に関する派生データ。 | 全アプリ・全画像や相手への受領は未確認。 |
| [T1636.003 Contact List](https://attack.mitre.org/techniques/T1636/003/) | 保護層3箇所で連絡先系の参照が問い合わせのURI引数に到達。 | 権限の実付与、返却データの内容、保存・送信は未確認。 |
| [T1636.004 SMS Messages](https://attack.mitre.org/techniques/T1636/004/)、[T1513 Screen Capture](https://attack.mitre.org/techniques/T1513/) | SMS照会と画面取得関連APIを確認。 | SMS発信や画面転送の成功は未観測。 |
| [T1414 Clipboard Data](https://attack.mitre.org/techniques/T1414/) | 変更通知コールバックと読取り処理の対応。 | 通常の貼付を除く。背景で常時読める、内容が送られるとの証拠はない。 |
| [T1624.001 Broadcast Receivers](https://attack.mitre.org/techniques/T1624/001/)、[T1437.001 Web Protocols](https://attack.mitre.org/techniques/T1437/001/) | 起動イベント、HTTP/WSS用構成とアプリ側の通信担当。 | 再開、接続、相手の受領には実記録が必要。 |

位置情報の既知の経路はAndroidXの昼夜判定として説明できるため、T1430の根拠から外した。端末管理APIは配布Manifest上の制約があり、消去実行として計上していない。
