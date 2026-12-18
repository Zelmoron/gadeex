# Mario

Простой платформер на Godot 4.7: дойди до флага, перепрыгивая ямы и врагов.

## Управление

- A / D или стрелки — идти
- Пробел, W или стрелка вверх — прыжок
- R — начать заново

Прыжок на врага сверху убивает его, касание сбоку — проигрыш. Падение в яму тоже начинает уровень заново.

## Архитектура

- `scenes/main.tscn`, `scripts/main.gd` — корневая сцена-координатор (связывает уровень, игрока и HUD по сигналам, обрабатывает рестарт).
- `scenes/levels/level_1.tscn`, `scripts/level.gd` — уровень с расставленными платформами, врагами и флагом.
- `scenes/characters/player.tscn`, `scripts/player.gd` — герой с конечным автоматом (FSM: `IDLE`, `RUN`, `JUMP`) и сигналом `died`.
- `scenes/characters/enemy.tscn`, `scripts/enemy.gd` — враг: патрулирует в пределах `patrol_distance`, проверяет прыжок сверху.
- `scenes/items/platform.tscn`, `scripts/platform.gd` — переиспользуемая платформа (`@tool` с настраиваемым `size`).
- `scenes/items/flag.tscn`, `scripts/flag.gd` — финишный флаг с сигналом `reached`.
- `scenes/ui/hud.tscn`, `scripts/hud.gd` — интерфейс (подсказка и сообщение о победе).
- `assets/hero.png` — спрайт героя (4×4 кадра).
- `assets/enemy.png` — спрайт врага-гриба.
- `assets/background.png` — фон уровня (небо, облака, холмы) для `Parallax2D`.
- `assets/platform.png` — тайлящаяся текстура платформ (трава и земля).
