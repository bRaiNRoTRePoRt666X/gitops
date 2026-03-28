package kubernetes.admission

deny[msg] {
  input.kind == "Deployment"
  not input.metadata.labels["app"]
  msg := sprintf("Deployment %v must have 'app' label", [input.metadata.name])
}

deny[msg] {
  input.kind == "Deployment"
  not input.metadata.labels["team"]
  msg := sprintf("Deployment %v must have 'team' label", [input.metadata.name])
}

deny[msg] {
  input.kind == "Deployment"
  input.spec.template.spec.containers[container].securityContext.runAsRoot == true
  msg := sprintf("Container %v must not run as root", [input.spec.template.spec.containers[container].name])
}
