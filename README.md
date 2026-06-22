<<<<<<< HEAD
=======
<<<<<<< HEAD
# soc-po-terraform
AWS CloudTrail × EventBridge × SNS を用いたセキュリティ監視PoC。ルートログイン、IAM変更、ログイン失敗を検知するSOC構成をTerraformで実装。
=======
>>>>>>> 864b0e4 (initial commit: terraform project)
# SOC PO Terraform（CloudTrail × EventBridge × SNS）

AWS上の操作の中から、セキュリティ的に怪しいものだけを拾って通知するためのTerraformです。

CloudTrailでログを取り、EventBridgeで条件に合うイベントを検知して、SNSに送ります。

---

## 検知しているイベント

### ① ルートログイン
ルートユーザーでのログイン。

### ② IAM変更
ユーザー作成、削除、ポリシー変更など。

### ③ ログイン失敗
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
<<<<<<< HEAD
=======
>>>>>>> 4bfc0c2 (initial commit: terraform project)
>>>>>>> 864b0e4 (initial commit: terraform project)
