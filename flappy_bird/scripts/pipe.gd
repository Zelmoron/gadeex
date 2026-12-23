extends Node2D

signal hit
signal scored

const SPEED = 150

func _process(delta: float) -> void:
	position.x -= SPEED * delta
	if position.x < -100:
		queue_free()


func _on_pipe_body_entered(_body: Node2D) -> void:
	hit.emit()


func _on_score_area_body_entered(_body: Node2D) -> void:
	scored.emit()
