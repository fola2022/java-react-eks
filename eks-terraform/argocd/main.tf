resource "helm_release" "argocd" {
  name             = "argocd"
  repository       = "https://argoproj.github.io/argo-helm"  
  chart            = "argo-cd"
  version          = var.chart_version
  timeout          = 600
  namespace        = "argocd"
  create_namespace = true
  values           = var.custom_values != "" ? [file("${path.root}/${var.custom_values}")] : []  
}