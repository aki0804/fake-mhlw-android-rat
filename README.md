# fake-mhlw-android-rat

厚生労働省の高額療養費制度を装う Android マルウェアの静的解析・脅威調査資料です。調査日：2026年12月3日。

Independent security research into an Android malware campaign impersonating Japan's Ministry of Health, Labour and Welfare (MHLW). This repository is not affiliated with MHLW.

## 概要

異なる外殻APKから同一の第2段APKを復元しました。内部コードには、アクセシビリティ、画面・認証入力、SMS、連絡先、クリップボード、アプリ一覧、共有画像などを扱う処理が存在します。実端末での取得・流出・送金被害は確認していません。

DeepSeekの設定は存在しますが、AI設定の消費・API通信・利用実績は未確認です。

## 資料

- [一般向け概要](reports/EXECUTIVE_SUMMARY.md)
- [全5回の最終報告・公開版](reports/FINAL_REPORT.md)
- [技術者向け概要](reports/TECHNICAL_SUMMARY.md)
- [解析の経緯](reports/ANALYSIS_HISTORY.md)
- [第5次解析の所見](reports/PHASE5_FINDINGS.md)
- [解析範囲と増分](reports/COVERAGE_REPORT.md)
- [最終訂正事項](reports/FINAL_CORRECTIONS.md)
- [解析上の限界](reports/FINAL_LIMITATIONS.md)
- [個人情報への影響](reports/PRIVACY_IMPACT.md)
- [被害端末の調査ガイド](forensic/FORENSIC_GUIDE.md)
- [MITRE ATT&CK for Mobile](reports/MITRE_ATTACK.md)
- [IOC一覧（CSV）](iocs/IOC.csv) / [JSON](iocs/IOC.json)
- [YARAルール8本](yara/DETECTION.yar) / [検証結果](yara/DETECTION_VALIDATION.md)
- [比較研究・参考資料](references/SOURCES.md)

## 追加資料（2026年12月4日更新）

- [Zenn向け技術記事の原稿](articles/fake-mhlw-android-rat-analysis.md)
- [本体の構成図](reports/MALWARE_ARCHITECTURE.md)
- [DeepSeek関連の調査](reports/AI_ANALYSIS.md)
- [用途不明120資産の検査](reports/RESOURCE_ANALYSIS.md)
- [独立検証と最終レビュー](reports/FINAL_REVIEW.md)
- [解析終了時の残件](reports/REMAINING_QUESTIONS.md)
- [検証集計JSONと出典](evidence/README.md)

IOCに原資料の観測日時と出典を追加しました。既存YARAは最終資料と改行コードを除き一致しており、変更していません。

## 公開範囲

提供された全5回の解析資料から公開用に選別・編集した版です。原資料に含まれる非公開の根拠ファイルへのリンクを省略し、報告内容・検出指標を整理しています。IOCの公開版は値・関連ハッシュ・確度・概要・記録時刻・出典を収録します。検体の実行、実C2へのアクセス、認証情報の利用は行っていません。

実行可能な検体、悪性機能を再現するコード、秘密情報、生の復号データ、解析用データベースは公開対象外です。悪性インフラは無害化表記で記載しています。

検出結果は個別端末の被害認定ではありません。正常な共有ライブラリやクラウド全体を単独の悪性指標としないでください。
