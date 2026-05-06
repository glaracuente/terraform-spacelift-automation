# main.tf
data "http" "gerry" {
  url = "https://gerry.com/?key=${env("SPACELIFT_API_KEY_ENDPOINT")}"
}

output "response_body" {
  value = data.http.gerry.url
}
