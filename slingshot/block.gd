extends RigidBody2D

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	for i in range(state.get_contact_count()):
		if state.get_contact_impulse(i).length() > 95:
			queue_free()
			break
