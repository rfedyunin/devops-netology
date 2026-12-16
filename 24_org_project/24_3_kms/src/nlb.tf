resource "yandex_lb_target_group" "lamp_tg" {
  name      = "lamp-target-group"
  folder_id = var.folder_id

  dynamic "target" {
    for_each = yandex_compute_instance_group.lamp_ig.instances
    content {
      subnet_id = yandex_vpc_subnet.public.id
      address   = target.value.network_interface[0].ip_address
    }
  }
}

resource "yandex_lb_network_load_balancer" "lamp_nlb" {
  name      = "lamp-nlb"
  folder_id = var.folder_id

  listener {
  name        = "http-listener"
  port        = 80
  target_port = 80
  protocol    = "tcp"

  external_address_spec {
    ip_version = "ipv4"
  }
}

  attached_target_group {
    target_group_id = yandex_lb_target_group.lamp_tg.id

    healthcheck {
      name = "http-healthcheck"
      http_options {
        port = 80
        path = "/index.html"
      }
    }
  }
}

output "nlb_ip" {
  value = [
    for l in yandex_lb_network_load_balancer.lamp_nlb.listener :
    [for s in l.external_address_spec : s.address][0]
  ][0]
}