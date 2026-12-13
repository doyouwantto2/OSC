{
  config,
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    # Version control
    git
    git-lfs
    lazygit

    # Containers and networking
    lazydocker
    sniffnet
    hurl
    live-server
    mmdbctl
    wget
    httpie

    # Documents and images
    mermaid-cli
    imagemagick
    ghostscript
    tectonic

    # Shell, files, and system inspection
    eza
    pstree
    tree
    fzf
    ripgrep
    fd
    direnv
    nix-direnv
    zoxide
    yazi
    btop
    unzip
    zip
    jq
    tree-sitter
  ];
}
