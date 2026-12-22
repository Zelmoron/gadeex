extends CanvasLayer

var coins := 0

@onready var _message: Label = $Message


func add_coin() -> void:
	coins += 1
	$Coins.text = "Монеты: " + str(coins)


func show_victory() -> void:
	_message.text = "Победа!  R — заново"


func clear_message() -> void:
	_message.text = ""
