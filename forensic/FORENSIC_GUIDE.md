# 被害端末で確認する痕跡（公開版）

最初にユーザー／仕事用プロファイル、アプリのパッケージ・署名・UID、端末時刻と取得時刻を対応付ける。以下は標本内の実装から導いた調査候補である。個別端末のファイル・生データは今回取得していない。

| アプリの私有領域または観測対象 | 証拠としての注意点 |
|---|---|
| 同梱・私有の server_config.json | 同梱版と私有版のハッシュ・取得時刻を別に記録する。1つの設定値で全経路の稼働を決めない。認証値は転記しない。 |
| files/locateValues.json と同梱辞書 | 利用者の端末で表示・判定が配布時と異なり得る。同じ名前でも版・内容・作成元は別途必要。 |
| 同梱 app_config.json | 表示可能な言語と実際に使われた表示を区別する。 |
| files/host_override.txt | 所有UID・mtime、DNS・TLSメタデータの時系列と照合。値の存在だけでは接続成功を立証できない。 |
| shared_prefs/authorization.xml、cipher_upload.xml | trueはローカル処理の進行。時刻・フラグが残っても値の内容・相手の受領・削除目的は確定しない。 |
| shared_prefs/data_upload_cache.xml、sms_sync_prefs.xml | 保存の成否、ファイルに入る具体値、SMS本文や通信先は補強証拠が必要。 |
| shared_prefs/system_optimize.xml、dxs_config.xml | 配布設定とは別の状態。端末の実行プロセス・権限・ログと照合する。 |
| 表示・接続に関連するストア | global_black_apps_prefs、inject_overlay_state、server_overlay_state、connection_block_state。対象パッケージ・プロファイルを確認。存在だけでは端末の実際のロック・表示・通信遮断を立証できない。 |
| Goの状態表・ログ | 実パスとディスク上のレコード形式は未確定。Android側の一覧や同名のログ候補と無条件で同一視しない。 |
| OS側の記録 | 対象ユーザーの導入元・署名、ユーザー補助の許可、画面投影、危険権限、管理者／所有者、アプリの使用履歴・UID別通信・復旧ジョブ。相互の時間関係が重要。 |

## 初動と復旧

被害が疑われる端末では認証や決済の利用を止め、管理者の手順で保全・封じ込めを行う。必要な証拠を保存した後、両段のアプリ、権限、アクセシビリティ、VPN、管理設定を確認する。信頼できる別の端末で、影響時間帯のログイン・送金・セッションを確認し、必要に応じ認証情報の変更やセッションの失効を行う。業務端末は管理担当者と復旧方法を決定する。

[個人情報の評価](../reports/PRIVACY_IMPACT.md)・[IOC](../iocs/IOC.csv)・[Androidの復旧ガイド](https://support.google.com/accounts/answer/9924802?hl=ja)
