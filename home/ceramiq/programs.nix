{ pkgs, lib, ... }: {
  programs.lan-mouse.enable = true;

  home.packages = with pkgs; [
    argocd
    cfssl
    cloudflared
    github-copilot-cli
    (lib.lowPrio minikube) # bundles its own bin/kubectl, which conflicts with pkgs.kubectl
    opencode
    openshift
    p7zip
    spotify
    terraform-docs
    tflint
    uv
    mysql84
  ];
}
