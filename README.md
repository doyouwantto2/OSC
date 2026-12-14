# NixOS Configuration

A modular and reusable configuration for [NixOS](https://nixos.org/), designed to manage the operating system and user environment declaratively.

The project separates **system configuration** (in `nixos/`) from **user dotfiles** (in `storage/`), with images kept in `assets/`.

The main goal is to make the configuration easier to maintain, reuse, extend, and migrate between machines.

# Repository Layout

```text
.
├── assets/    # screenshots and other images used by this README
├── nixos/     # NixOS modules
└── storage/   # single Stow package that maps directly to $HOME
```

`flake.nix` defines the inputs and `nixosConfigurations`; everything under
`nixos/` is a NixOS module. `storage/` is activated with `stow .` from that
directory.

# Design Principles

```mermaid
mindmap
  root((NixOS Configuration))
    Declarative
      Configuration as code
      Desired system state
    Modular
      Independent modules
      Separation of concerns
    Reusable
      Shared configuration
      Multiple machines
    Reproducible
      Version control
      Rebuildable environment
```

# Workflow

## Neovim

![](assets/niri-osc-workspace-nix-flake.png)

![](assets/nextjs-dev-neovim.png)

![](assets/python-coding.png)

![](assets/rust-ramish-lazygit.png)

## Niri

![](assets/select-wallpaper-trees.png)

![](assets/yazi-vs-profile.png)

![](assets/overview-niri-app-launcher.png)

![](assets/alt-tab-jury.png)

## ![](assets/tsubasa-atcoder.png)

# License

See [`LICENSE`](LICENSE) for the license of this project.
