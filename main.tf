terraform {
  required_providers {
    null = {
      source = "hashicorp/null"
    }
  }
}

resource "null_resource" "ngrok_tunnel" {
  triggers = {
    always_run = timestamp()
  }

  provisioner "local-exec" {
    command = "nohup ngrok http 8080 > /dev/null 2>&1 & sleep 5 && curl -s http://127.0.0.1:4040/api/tunnels > ngrok_api.json"
  }
}

output "ngrok_url" {
  value = try(
    jsondecode(file("ngrok_api.json")).tunnels[0].public_url,
    "ngrok not ready yet"
  )
}
