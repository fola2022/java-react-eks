resource "helm_release" "argocd" {
  name             = "argocd"
  chart            = "${path.root}/argo-cd-7.7.1.tgz" 
  version          = var.chart_version
  timeout          = 600
  namespace        = "argocd"
  create_namespace = true
}
