# セキュリティアラート用の SNSトピックの作成
resource "aws_sns_topic" "security_alert" {
  provider = aws.us_east_1
  name     = "security-alert-topic"
}

# 上記トピックへのメールサブスクリプション
resource "aws_sns_topic_subscription" "security_alert_email" {
  provider  = aws.us_east_1
  topic_arn = aws_sns_topic.security_alert.arn
  protocol  = "email"
  endpoint  = var.security_alert_email
}

# EventBridge から SNS へ通知を許可するポリシー
resource "aws_sns_topic_policy" "security_alert_policy" {
  provider = aws.us_east_1
  arn      = aws_sns_topic.security_alert.arn

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "events.amazonaws.com"
        }
        Action   = "sns:Publish"
        Resource = aws_sns_topic.security_alert.arn
      }
    ]
  })
}


