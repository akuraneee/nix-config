# NixOS для десктопа и ноутбука

Один flake содержит два профиля. Выбирай профиль по имени хоста.

| Машина | Профиль | Конфигурация оборудования |
| --- | --- | --- |
| Десктоп с NVIDIA и Niri | `nixos` | `hardware-configuration.nix` |
| Ноутбук с Intel, MX150 и GNOME | `laptop` | `hosts/laptop/hardware-configuration.nix` |

```sh
# Десктоп
sudo nixos-rebuild switch --flake .#nixos

# Ноутбук
sudo nixos-rebuild switch --flake .#laptop
```

Команда `sudo nixos-rebuild switch --flake .` выбирает профиль по текущему имени
хоста. Общие настройки и пакеты находятся в `hosts/common.nix`, `packages.nix`
и `home.nix`. Настройки каждого профиля находятся в `hosts/pc` и `hosts/laptop`.

На ноутбуке корень Btrfs находится внутри LUKS2, а EFI-раздел смонтирован
в `/boot`. При замене диска обнови UUID, точки монтирования и подтома в
конфигурации оборудования ноутбука. Рабочий стол использует Intel. Для запуска
приложения на MX150 используй `nvidia-offload <программа>`.

Дотфайлы Fish, Ghostty и GTK хранятся в отдельном Git-репозитории
[`akuraneee/niri-dots`](https://github.com/akuraneee/niri-dots). На каждой
машине клонируй его, если локальной копии ещё нет, и подключи общие пакеты
через Stow:

```sh
git clone https://github.com/akuraneee/niri-dots.git ~/niri-dots
cd ~/niri-dots
stow fish ghostty gtk
```

На обеих машинах можно подключить дотфайлы Niri и его утилит из того же
репозитория. Niri доступен в обоих профилях. Сессия по умолчанию на
ноутбуке — GNOME.

Для экспорта общих настроек GNOME запусти `./dump-gnome.sh` из сеанса
GNOME без `sudo`. Перед заменой файла скрипт проверяет синтаксис и вычисляет
оба профиля. Предыдущая версия сохраняется рядом с файлом с суффиксом `.old`.
