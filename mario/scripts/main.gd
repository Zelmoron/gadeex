extends Node2D

@onready var _level: Node2D = $Level
@onready var _player: CharacterBody2D = $Player
@onready var _hud: CanvasLayer = $HUD


func _ready() -> void:
	_level.completed.connect(_on_level_completed)
	_player.died.connect(_on_player_died)
	for coin in $Level/Coins.get_children():
		coin.collected.connect(_hud.add_coin)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("restart"):
		_restart()


func _on_level_completed() -> void:
	_player.stop()
	_hud.show_victory()


func _on_player_died() -> void:
	_restart()


func _restart() -> void:
	get_tree().reload_current_scene.call_deferred()
