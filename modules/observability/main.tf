resource "aws_cloudwatch_log_group" "eks" {
  name = "/aws/eks/${var.cluster_name}/cluster"
  retention_in_days = 90
}
resource "aws_cloudwatch_dashboard" "foundation" {
  dashboard_name = "${var.name}-foundation"
  dashboard_body = jsonencode({
    widgets = [{
      type = "text"
      x = 0
      y = 0
      width = 24
      height = 3
      properties = {
        markdown = "# Banking Cloud Foundation\nNon-production infrastructure dashboard."
      }
    }]
  })
}