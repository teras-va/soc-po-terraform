# SOC PO Terraform（CloudTrail × EventBridge × SNS）

AWS上の操作の中から、セキュリティ的に怪しいものだけを拾って通知するためのTerraformです。

CloudTrailでログを取り、EventBridgeで条件に合うイベントを検知して、SNSに送ります。

---

## 検知しているイベント

### ルートログイン
ルートユーザーでのログイン。

### IAM変更
ユーザー作成、削除、ポリシー変更など。

### ログイン失敗
ConsoleLoginの失敗イベント。

---

## 構成

### CloudTrail
全API操作のログをS3に保存します。

### EventBridge
CloudTrailイベントから対象の操作だけを抽出します。

### SNS
検知したイベントを受け取り、メールで通知します。

---

## ディレクトリ

### providers.tf
AWSプロバイダ設定。

---

### cloudtrail.tf
CloudTrailとS3バケットの作成。

---

### sns.tf
SNSトピックとメール通知設定。

---

### eventbridge.tf
ルートログイン、IAM変更、ログイン失敗の検知ルールとSNS連携。

---

## 実行方法

```bash
cd "project/SOC PO"

terraform init -backend=false -input=false
terraform validate
terraform plan
terraform apply
```
---

## 追記

### リージョン設計について
当初は東京リージョン（ap-northeast-1）で構築していたが、
ConsoleLoginなどのグローバル系イベントが us-east-1 に記録される特性があることを確認した。

そのため、認証系イベントの検知については us-east-1 側にEventBridgeとSNSを構成し、検知漏れを防ぐ設計に変更した。

### 通知可読性の課題
SNS経由の通知がCloudTrailのJSONそのまま送信されており、読みづらいと感じた。 

このため、Lambdaを用いて必要情報のみを抽出し、通知フォーマットを整形する改善を検討。

### Terraform destroy時の課題
S3バケット内にオブジェクトが残っている場合、terraform destroy が失敗する問題があったため、force_destroy = true を設定し、削除可能な構成とした。
