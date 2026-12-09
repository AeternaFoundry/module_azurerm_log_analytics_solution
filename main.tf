resource "azurerm_log_analytics_solution" "log_analytics_solutions" {
  for_each = var.log_analytics_solutions

  location              = each.value.location
  resource_group_name   = each.value.resource_group_name
  solution_name         = each.value.solution_name
  workspace_name        = each.value.workspace_name
  workspace_resource_id = each.value.workspace_resource_id
  tags                  = each.value.tags

  plan {
    product        = each.value.plan.product
    promotion_code = each.value.plan.promotion_code
    publisher      = each.value.plan.publisher
  }

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

