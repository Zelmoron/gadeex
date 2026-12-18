extends RigidBody2D


func launch(initial_velocity: Vector2) -> void:
	freeze = false
	linear_velocity = initial_velocity
