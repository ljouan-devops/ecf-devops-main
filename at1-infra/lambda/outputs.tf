output "lambda_function_name" {
  value = aws_lambda_function.hello.function_name
}

output "lambda_function_arn" {
  value = aws_lambda_function.hello.arn
}

output "lambda_function_url" {
  value = aws_lambda_function_url.hello_url.function_url
}
