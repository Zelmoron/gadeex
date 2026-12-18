extends RigidBody2D

signal destroyed

const BREAK_IMPULSE := 95.0

var _is_broken := false


func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if _is_broken:
		return
	for i in range(state.get_contact_count()):
		if state.get_contact_impulse(i).length() > BREAK_IMPULSE:
			_is_broken = true
			destroyed.emit()
			queue_free()
			break
