# NixOS для ПК

Конфигурация компьютера с именем `nixos`. Настройки оборудования находятся в `hardware-configuration.nix`.

Чтобы применить конфигурацию из `~/nixos-pc`:

```sh
sudo nixos-rebuild switch --flake "$HOME/nixos-pc#nixos"
```
