extends Node2D

signal blocks_changed(remaining: int)
signal all_blocks_destroyed

var _remaining_blocks := 0

@onready var _slingshot: Node2D = $Slingshot
@onready var _blocks: Node2D = $Blocks


func _ready() -> void:
	_remaining_blocks = _blocks.get_child_count()
	for block in _blocks.get_children():
		block.destroyed.connect(_on_block_destroyed)


func get_slingshot() -> Node2D:
	return _slingshot


func get_blocks_count() -> int:
	return _remaining_blocks


func _on_block_destroyed() -> void:
	_remaining_blocks = maxi(0, _remaining_blocks - 1)
	blocks_changed.emit(_remaining_blocks)
	if _remaining_blocks == 0:
		all_blocks_destroyed.emit()
