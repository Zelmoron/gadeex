extends CanvasLayer

@onready var _message: Label = $Message


func show_victory() -> void:
	_message.text = "Победа!  R — заново"


func clear_message() -> void:
	_message.text = ""
