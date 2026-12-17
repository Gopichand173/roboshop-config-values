variable "token"{}

variable "secret-mounts"{
  default = {
    roboshop-dev = {
      description = "roboshop project dev secrets"
    }
    roboshop-infra = {
      description = "Roboshop project dev secrets"
    }
  }
}
variable "secrets"{
  default = {
  cart = {
      secret_mount = "roboshop-dev"
      kv = {
        REDIS_HOST = "redis-dev.gdevops72.com",
        CATALOGUE_HOST = "catalogue-dev.gdevops72.com",
        CATALOGUE_PORT = "8080"
      }
    }
    frontend = {
      secret_mount = "roboshop-dev"
      kv = {
        CATALOGUE_URl = "http://catalogue-dev.gdevops72.com:8080/",
        USER_URl      = "http://user-dev.gdevops72.com:8080/",
        CART_URl      = "http://cart-dev.gdevops72.com:8080/",
        SHIPPING_URl  = "http://shipping-dev.gdevops72.com:8080/",
        SHIPPING_URl  = "http://shipping-dev.gdevops72.com:8080/",
        PAYMENT_URl   = "http://payment-dev.gdevops72.com:8080/"
        CATALOGUE_HOST= "catalogue-dev.gdevops72.com"
        CATALOGUE_PORT= "8080"
        USER_HOST= "user-dev.gdevops72.com"
        USER_PORT= "8080"
        CART_HOST= "cart-dev.gdevops72.com"
        CART_PORT= "8080"
        SHIPPING_HOST= "shipping-dev.gdevops72.com"
        SHIPPING_PORT= "8080"
        PAYMENT_HOST= "payment-dev.gdevops72.com"
        PAYMENT_PORT= "8080"
      }
    }
    catalogue = {
      secret_mount = "roboshop-dev"
      kv = {
        MONGO = "true",
        MONGO_URL      = "mongodb://mongodb-dev.gdevops72.com:27017/catalogue"
        DB_TYPE = "mongo"
        APP_GIT_URL = "https://github.com/roboshop-devops-project-v3/catalogue"
        DB_HOST = "mongodb-dev.gdevops72.com"
        SCHEMA_FILE = "db/master-data.js"

      }
    }
    user = {
      secret_mount = "roboshop-dev"
      kv = {
        MONGO = "true"
        REDIS_URL = "redis://redis-dev.gdevops72.com:6379",
        MONGO_URL      = "mongodb://mongodb-dev.gdevops72.com:27017/users"
      }
    }

    mysql = {
      secret_mount = "roboshop-dev"
      kv = {
        ROOT_PASSWORD = "RoboShop@1"
      }
    }
    rabbitmq = {
       secret_mount = "roboshop-dev"
       kv = {
         APP_USER     = "roboshop",
         APP_PASSWORD = "roboshop123"
  }
}
    shipping = {
      secret_mount = "roboshop-dev"
      kv = {
        CART_ENDPOINT = "cart-dev.gdevops72.com:8080"
        DB_HOST = "mysql-dev.gdevops72.com"
        DB_USER = "root"
        DB_PASS= "RoboShop@1"
        APP_GIT_URL = "https://github.com/roboshop-devops-project-v3/shipping"
        SCHEMA_FILE = "db/{{ item }}.sql"


      }
    }
    payment = {
      secret_mount = "roboshop-dev"
      kv = {
        CART_HOST     = "cart-dev.gdevops72.com"
        CART_PORT = "8080"
        USER_HOST     = "user-dev.gdevops72.com"
        USER_PORT = "8080"
        AMQP_HOST    = "rabbitmq-dev.gdevops72.com"
        AMQP_USER = "roboshop"
        AMQP_PASS    = "roboshop123"



      }
    }
    ssh = {
      secret_mount = "roboshop-infra"
      kv = {
        username     = "ec2-user",
        password     = "DevOps321"
      }
    }

  }
}