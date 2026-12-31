# MacOS Setup

First time build:


```bash
nix run nix-darwin/master#darwin-rebuild -- build --flake .
sudo nix --extra-experimental-features "nix-command flakes" run nix-darwin/master#darwin-rebuild -- switch --flake .
```

Subsequent builds / runs:
```bash
darwin-rebuild build --flake . 
darwin-rebuild switch --flake . --sudo
```
