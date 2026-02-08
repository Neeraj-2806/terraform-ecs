resource "aws_ecs_service" "nginx_service" {
  name            = "nginx-service"
  cluster         = aws_ecs_cluster.foo.id
  task_definition = aws_ecs_task_definition.nginx_task.arn

  desired_count = 2  # adjust as needed

  launch_type = null  # null because using capacity provider strategy

  capacity_provider_strategy {
    capacity_provider = aws_ecs_capacity_provider.ecs_cp.name
    weight            = 1
    base              = 1
  }

  network_configuration {
    subnets          = var.private_subnet_ids
    security_groups  = [aws_security_group.ecs_sg.id]
    assign_public_ip = false
  }

  load_balancer {
    target_group_arn = aws_lb_target_group.nginx_tg.arn
    container_name   = "nginx"
    container_port   = 80
  }

  deployment_minimum_healthy_percent = 50
  deployment_maximum_percent         = 200

  health_check_grace_period_seconds = 30
  enable_ecs_managed_tags           = true
  propagate_tags                     = "SERVICE"

  scheduling_strategy = "REPLICA"

  depends_on = [
    aws_lb_listener.nginx_listener
  ]
}
