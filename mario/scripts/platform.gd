@tool
extends StaticBody2D

@export var size := Vector2(120, 20):
	set(value):
		size = value
		_apply_size()

@onready var _collision: CollisionShape2D = $CollisionShape2D
@onready var _visual: TextureRect = $Visual
@onready var _border: Panel = $Border


func _ready() -> void:
	_apply_size()


func _apply_size() -> void:
	if not is_node_ready():
		return
	var shape := _collision.shape
	if shape == null:
		shape = RectangleShape2D.new()
	else:
		shape = shape.duplicate()
	shape.size = size
	_collision.shape = shape
	_collision.position = size / 2.0
	_visual.size = size
	_border.size = size
