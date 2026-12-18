extends CanvasLayer

signal start_requested
signal menu_requested

@onready var _status: Label = $HUD/Status
@onready var _hud_hint: Label = $HUD/Hint
@onready var _hud_menu_button: Button = $HUD/Menu
@onready var _menu: ColorRect = $Menu
@onready var _menu_title: Label = $Menu/Title
@onready var _menu_hint: Label = $Menu/Hint
@onready var _start_button: Button = $Menu/Start
@onready var _retry_button: Button = $Menu/Retry


func _ready() -> void:
	_start_button.pressed.connect(start_requested.emit)
	_hud_menu_button.pressed.connect(menu_requested.emit)
	_retry_button.pressed.connect(menu_requested.emit)


func hide_menu() -> void:
	_menu.hide()


func update_hud(shots: int, blocks: int, show_hint: bool) -> void:
	_status.text = "Снаряды: %d    Блоки: %d" % [shots, blocks]
	_hud_hint.visible = show_hint


func show_finish(message: String) -> void:
	_menu_title.text = message
	_menu_hint.hide()
	_start_button.hide()
	_retry_button.show()
	_menu.show()
