resource "azurerm_application_gateway" "appgw" {
  for_each = var.app_gateways

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location

  sku {
    name     = each.value.sku_name
    tier     = each.value.sku_tier
    capacity = each.value.capacity
  }

  gateway_ip_configuration {
    name      = "${each.value.name}-gateway-ip-cfg"
    subnet_id = data.azurerm_subnet.appgw_subnet[each.key].id
  }

  frontend_port {
    name = "${each.value.name}-frontend-port"
    port = each.value.frontend_port
  }

  frontend_ip_configuration {
    name                 = "${each.value.name}-frontend-ip"
    public_ip_address_id = data.azurerm_public_ip.appgw_pip[each.key].id
  }

  backend_address_pool {
    name         = "${each.value.name}-backend-pool"
    ip_addresses = lookup(var.backend_ip_addresses, each.key, [])
  }

  probe {
    name                = "${each.value.name}-http-probe"
    protocol            = each.value.protocol
    path                = each.value.health_probe_path
    host                = "127.0.0.1"
    interval            = each.value.health_probe_interval
    timeout             = each.value.health_probe_timeout
    unhealthy_threshold = each.value.health_probe_threshold

    match {
      status_code = ["200-399"]
    }
  }

  backend_http_settings {
    name                  = "${each.value.name}-http-settings"
    cookie_based_affinity = each.value.cookie_based_affinity
    port                  = each.value.backend_port
    protocol              = each.value.protocol
    request_timeout       = each.value.request_timeout
    probe_name            = "${each.value.name}-http-probe"
  }

  http_listener {
    name                           = "${each.value.name}-http-listener"
    frontend_ip_configuration_name = "${each.value.name}-frontend-ip"
    frontend_port_name             = "${each.value.name}-frontend-port"
    protocol                       = each.value.protocol
  }

  request_routing_rule {
    name                       = "${each.value.name}-routing-rule"
    priority                   = 100
    rule_type                  = "Basic"
    http_listener_name         = "${each.value.name}-http-listener"
    backend_address_pool_name  = "${each.value.name}-backend-pool"
    backend_http_settings_name = "${each.value.name}-http-settings"
  }
}
