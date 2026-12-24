output "nginx_url" {
  value = "http://localhost:${var.web_port}/"
}

output "couchdb_admin_url" {
  value = "http://localhost:${var.couchdb_port}/_utils/"
}
