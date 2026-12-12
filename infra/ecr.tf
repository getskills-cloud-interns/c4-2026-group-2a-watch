# You built this last week. Reference it, do not recreate it.
data "aws_ecr_repository" "app" {
  name = "task-tracker"
}
