variable "token"{}

variable "secret-mounts"{
  default = {
    roboshop-dev = {
      description = "roboshop project dev secrets"
    }

  }
}
variable "secrets"{
  default = {
  cart = {
      secret_mount = "roboshop-dev"
      kv = {
        REDIS_HOST = "redis-dev.gdevops72.com",
        CATALOGUE_HOST = "catalogue-dev.gdevops72.com"
        CATALOGUE_PORT = 8080
      }
    }
    frontend = {
      secret_mount = "roboshop-dev"
      kv = {
        CATALOGUE_URl = "http://catalogue-dev.gdevops72.com:8080/"
        USER_URl      = "http://user-dev.gdevops72.com:8080/"
        CART_URl      = "http://cart-dev.gdevops72.com:8080/"
        SHIPPING_URl  = "http://shipping-dev.gdevops72.com:8080/cities/"
        SHIPPING_URl  = "http://shipping-dev.gdevops72.com:8080/cities/"
        PAYMENT_URl   = "http://payment-dev.gdevops72.com:8080/"
}}
    mongodb = {
      secret_mount = "roboshop-dev"
      kv = {
        CATALOGUE_URl = "http://catalogue-dev.gdevops72.com:8080/"
        USER_URl      = "http://user-dev.gdevops72.com:8080/"
        CART_URl      = "http://cart-dev.gdevops72.com:8080/"
        SHIPPING_URl  = "http://shipping-dev.gdevops72.com:8080/cities/"
        SHIPPING_URl  = "http://shipping-dev.gdevops72.com:8080/cities/"
        PAYMENT_URl   = "http://payment-dev.gdevops72.com:8080/"
      }}



  } }