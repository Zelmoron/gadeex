extends Node2D

signal completed

@onready var _flag: Area2D = $Flag


func _ready() -> void:
	_flag.reached.connect(completed.emit)
