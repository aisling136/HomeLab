terraform {
  required_version = "~> 1.13.0"

  backend "local" {
  }

  encryption {
    key_provider "pbkdf2" "key" { passphrase = var.state_secret }
    method "aes_gcm" "cipher" { keys = key_provider.pbkdf2.key }
    state { method = method.aes_gcm.cipher }
  }

  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 5.30.0"
    }

    http = {
      source  = "hashicorp/http"
      version = "~> 3.6.0"
    }

    random = {
      source  = "hashicorp/random"
      version = "3.9.1"
    }

    onepassword = {
      source = "1Password/onepassword"
      version = "~> 3.5.0"
    }
  }
}

provider "cloudflare" {
  email   = var.cloudflare_email
  api_key = var.cloudflare_api_key
}

provider "random" {
}

provider "onepassword" {
  service_account_token = var.onepass_service_account_token
}
