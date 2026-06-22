# ルートユーザーのコンソールログインを検知し、SNS に通知する設定
resource "aws_cloudwatch_event_rule" "root_login" {
  provider = aws.us_east_1
  name     = "detect-root-login"

  event_pattern = jsonencode({
    source = ["aws.signin"]
    detail = {
      eventName = ["ConsoleLogin"]
      userIdentity = {
        type = ["Root"]
      }
    }
  })
}

# ルールの検知結果を SNS トピックに送るターゲット
resource "aws_cloudwatch_event_target" "root_login_to_sns" {
  provider  = aws.us_east_1
  rule      = aws_cloudwatch_event_rule.root_login.name
  target_id = "sns"
  arn       = aws_sns_topic.security_alert.arn
}

# IAM の変更イベントを検知し、SNS に通知する設定
resource "aws_cloudwatch_event_rule" "iam_change" {
  provider = aws.us_east_1
  name     = "detect-iam-change"

  event_pattern = jsonencode({
    source = ["aws.iam"]
    detail = {
      eventName = [
        "CreateUser",
        "DeleteUser",
        "AttachUserPolicy",
        "DetachUserPolicy",
        "PutUserPolicy",
        "CreateRole",
        "DeleteRole"
      ]
    }
  })
}

resource "aws_cloudwatch_event_target" "iam_change_to_sns" {
  provider  = aws.us_east_1
  rule      = aws_cloudwatch_event_rule.iam_change.name
  target_id = "sns"
  arn       = aws_sns_topic.security_alert.arn
}

# ログイン失敗イベントを検知し、SNS に通知する設定
resource "aws_cloudwatch_event_rule" "login_failure" {
  provider = aws.us_east_1
  name     = "detect-login-failure"

  event_pattern = jsonencode({
    source = ["aws.signin"]
    detail = {
      eventName = ["ConsoleLogin"]
      responseElements = {
        ConsoleLogin = ["Failure"]
      }
    }
  })
}

resource "aws_cloudwatch_event_target" "login_failure_to_sns" {
  provider  = aws.us_east_1
  rule      = aws_cloudwatch_event_rule.login_failure.name
  target_id = "sns"
  arn       = aws_sns_topic.security_alert.arn
}
