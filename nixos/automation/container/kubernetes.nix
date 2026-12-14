{
  config,
  pkgs,
  lib,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    kubectl
    helm
    k9s
    stern
    minikube
    kind
    rancher
  ];
}
