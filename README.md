# NixOS Configuration

A modular and reusable configuration for [NixOS](https://nixos.org/), designed to manage the operating system and user environment declaratively.

The project separates **machine-specific configuration**, **system configuration**, **user dotfiles**, and **shared setup** into independent layers.

The main goal is to make the configuration easier to maintain, reuse, extend, and migrate between machines.

______________________________________________________________________

# Setup and migration

NixOS installs applications, fish, and GNU Stow. Packages are grouped by
purpose under `nixos/system`: automation (system, networking, containers and
databases), desktop, development, communication, study, and entertainment.
NixOS services can also install packages implicitly.

`nixos/storage` is one Stow package. Its top level maps directly to `$HOME`:
`.config/`, `Pictures/Wallpapers/`, `.bashrc`, `.bash_profile`, `.profile`,
and `.face`. Its `.stowrc` sets the target to `$HOME` and ignores itself.

```bash
mkdir -p "$HOME/.config/fish" "$HOME/Pictures"
cd nixos/storage
stow --simulate --verbose .
stow .
```

Once activated, Stow links whole directories such as `~/.config/nvim` and
`~/Pictures/Wallpapers`, so files added inside them appear without rerunning
Stow. Adding a new top-level directory or file requires running `stow .` again.
Stow does not overwrite conflicting files.

## Switching from Home Manager

1. Review the changes and rebuild NixOS with `sudo nixos-rebuild switch --flake .`.
   This installs Stow and fish and makes `EDITOR=nvim` available to sessions.
2. From `nixos/storage`, run `stow --simulate --verbose .`. Existing Home
   Manager links will be reported as conflicts. Do not use `stow --adopt`.
3. Back up the old Home Manager links without touching unrelated files. The
   following moves only links pointing directly into the active Home Manager
   `home-files` tree; it does not follow or move their contents:

   ```bash
   hm_files=$(readlink -f "$HOME/.local/state/nix/profiles/home-manager/home-files")
   if [ -d "$hm_files" ] && backup=$(mktemp -d "$HOME/home-manager-links-backup.XXXXXXXX"); then
     while IFS= read -r -d '' source; do
       relative=${source#"$hm_files"/}
       target=$HOME/$relative
       if [ -L "$target" ] && [ "$(readlink "$target")" = "$source" ]; then
         mkdir -p "$backup/$(dirname "$relative")"
         mv -- "$target" "$backup/$relative"
       fi
     done < <(find "$hm_files" -type l -print0)
     printf 'Backed up links to %s\n' "$backup"
   else
     echo "Home Manager files not found or backup creation failed"
   fi
   ```

   Run this block in Bash. Review any remaining conflicts individually; do not
   replace personal files or directories without backing them up.
4. Repeat the dry run, then run `stow .` from `nixos/storage`. Start a new
   login session and verify Bash, fish, desktop apps, and wallpapers. Do not
   reactivate the old Home Manager generation: it would reclaim the links.
5. The old Home Manager profile and generations are not automatically deleted.
   Once satisfied, review `nix profile list` before removing its
   `home-manager-path` entry; it may contain packages not otherwise installed.
   Keep the link backup until migration is verified. To roll back, remove Stow's
   links with `stow --delete .` from `nixos/storage`, restore the previous
   repository configuration and `nixos/user/storage` layout, then restore the
   backed-up links.

The old configuration referenced a `rofi` directory that does not exist in
this checkout; no replacement link is created for it.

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
