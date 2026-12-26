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
    talos = {
      source  = "siderolabs/talos"
      version = "0.13.0-beta.1"
    }
  }
}
