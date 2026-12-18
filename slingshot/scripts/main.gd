extends Node2D

enum State { MENU, PLAYING, FINISHED }

const INITIAL_SHOTS := 4
const CAMERA_MAX_Y := 270.0
const CAMERA_OFFSET_Y := 160.0

var current_state: State = State.MENU
var _shots := INITIAL_SHOTS

@onready var _level: Node2D = $Level
@onready var _camera: Camera2D = $Camera2D
@onready var _ui: CanvasLayer = $UI
@onready var _slingshot: Node2D = _level.get_slingshot()


func _ready() -> void:
	_ui.start_requested.connect(_on_start_requested)
	_ui.menu_requested.connect(_on_menu_requested)
	_slingshot.shot_fired.connect(_on_shot_fired)
	_slingshot.shot_finished.connect(_on_shot_finished)
	_level.blocks_changed.connect(_on_blocks_changed)
	_level.all_blocks_destroyed.connect(_on_all_blocks_destroyed)

	_slingshot.set_enabled(false)
	_refresh_hud()


func _physics_process(_delta: float) -> void:
	var bird_pos: Vector2 = _slingshot.get_bird_global_position()
	_camera.position.x = bird_pos.x
	_camera.position.y = minf(CAMERA_MAX_Y, bird_pos.y + CAMERA_OFFSET_Y)


func _on_start_requested() -> void:
	current_state = State.PLAYING
	_ui.hide_menu()
	_slingshot.set_enabled(true)
	_refresh_hud()


func _on_menu_requested() -> void:
	get_tree().reload_current_scene()


func _on_shot_fired() -> void:
	_shots -= 1
	_refresh_hud()


func _on_shot_finished() -> void:
	if current_state != State.PLAYING:
		return
	if _shots == 0:
		_finish("Попытки закончились")
		return
	_slingshot.reload_bird()
	_refresh_hud()


func _on_blocks_changed(_remaining: int) -> void:
	_refresh_hud()


func _on_all_blocks_destroyed() -> void:
	if current_state == State.PLAYING:
		_finish("Все блоки разбиты!")


func _refresh_hud() -> void:
	_ui.update_hud(_shots, _level.get_blocks_count(), not _slingshot.is_flying())


func _finish(message: String) -> void:
	current_state = State.FINISHED
	_slingshot.stop()
	_ui.show_finish(message)
