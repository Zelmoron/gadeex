extends Node2D

signal shot_fired
signal shot_finished

enum State { DISABLED, READY, DRAGGING, FLYING }

const MAX_PULL := 118.0
const MIN_PULL := 10.0
const GRAB_RADIUS := 30.0
const POWER := 10.0
const BIRD_SCENE := preload("res://scenes/characters/bird.tscn")

var current_state: State = State.DISABLED

@onready var _bands: Line2D = $Bands
@onready var _bird: RigidBody2D = $Bird
@onready var _shot_timer: Timer = $ShotTimer


func _ready() -> void:
	_shot_timer.timeout.connect(_on_shot_timer_timeout)


func _input(event: InputEvent) -> void:
	if current_state == State.DISABLED or current_state == State.FLYING:
		return

	if event is InputEventMouseMotion and current_state == State.DRAGGING:
		_aim(make_input_local(event).position)
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		var local_pos: Vector2 = make_input_local(event).position
		if event.pressed and current_state == State.READY:
			if local_pos.distance_to(_bird.position) < GRAB_RADIUS:
				current_state = State.DRAGGING
		elif not event.pressed and current_state == State.DRAGGING:
			_aim(local_pos)
			_release()


func _physics_process(_delta: float) -> void:
	var band_target := _bird.position if current_state == State.DRAGGING else Vector2.ZERO
	_bands.set_point_position(1, band_target)


func set_enabled(enabled: bool) -> void:
	if enabled:
		if current_state == State.DISABLED:
			current_state = State.READY
	else:
		current_state = State.DISABLED


func is_flying() -> bool:
	return current_state == State.FLYING


func get_bird_global_position() -> Vector2:
	return _bird.global_position


func reload_bird() -> void:
	_bird.queue_free()
	_bird = BIRD_SCENE.instantiate()
	_bird.position = Vector2.ZERO
	add_child(_bird)
	current_state = State.READY


func stop() -> void:
	_shot_timer.stop()
	current_state = State.DISABLED


func _aim(local_mouse: Vector2) -> void:
	_bird.position = local_mouse.limit_length(MAX_PULL)


func _release() -> void:
	var pull := -_bird.position
	_bird.position = Vector2.ZERO
	if pull.length() < MIN_PULL:
		current_state = State.READY
		return

	current_state = State.FLYING
	_bird.launch(pull * POWER)
	_shot_timer.start()
	shot_fired.emit()


func _on_shot_timer_timeout() -> void:
	shot_finished.emit()
