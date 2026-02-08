resource "aws_ecs_cluster" "foo" {
  name = "GemGem-ecs-cluster"

  setting {
    name  = "containerInsights"
    value = "enabled"
  }
}