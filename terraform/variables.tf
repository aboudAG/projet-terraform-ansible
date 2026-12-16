variable "container_name" {
  description = "Nom du conteneur (le serveur)"
  type        = string
  default     = "web-demo"
}

variable "port" {
  description = "Port du PC sur lequel le site sera accessible"
  type        = number
  default     = 8080
}
