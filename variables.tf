variable "name_prefix" {
  description = "Префикс имён контейнеров"
  type        = string
  default     = "ct1"
}

variable "web_port" {
  description = "Внешний порт Nginx"
  type        = number
  default     = 8080
}

variable "couchdb_port" {
  description = "Внешний порт CouchDB"
  type        = number
  default     = 5984
}

variable "couchdb_password" {
  description = "Пароль администратора CouchDB"
  type        = string
  sensitive   = true
}
