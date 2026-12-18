class_name Player
extends CharacterBody2D

signal died

enum State { IDLE, RUN, JUMP }

const SPEED := 220.0
const JUMP_SPEED := -520.0
const BOUNCE_SPEED := -350.0
const GRAVITY := 1300.0
const FALL_LIMIT_Y := 700.0

var current_state: State = State.IDLE
var _is_dead := false

@onready var _sprite: Sprite2D = $Sprite


func _ready() -> void:
	set_state(State.IDLE)


func _physics_process(delta: float) -> void:
	velocity.y += GRAVITY * delta

	match current_state:
		State.IDLE:
			_handle_idle()
		State.RUN:
			_handle_run()
		State.JUMP:
			_handle_jump()

	_update_flip()
	move_and_slide()
	_sync_air_state()

	if position.y > FALL_LIMIT_Y:
		die()


func set_state(new_state: State) -> void:
	current_state = new_state


func bounce() -> void:
	velocity.y = BOUNCE_SPEED
	set_state(State.JUMP)


func die() -> void:
	if _is_dead:
		return
	_is_dead = true
	died.emit()


func stop() -> void:
	velocity = Vector2.ZERO
	_sprite.frame = 0
	set_physics_process(false)


func _handle_idle() -> void:
	_sprite.frame = 0
	var direction := Input.get_axis("move_left", "move_right")
	velocity.x = direction * SPEED

	if Input.is_action_just_pressed("jump") and is_on_floor():
		_jump()
	elif direction != 0.0:
		set_state(State.RUN)


func _handle_run() -> void:
	_sprite.frame = 4 + (Time.get_ticks_msec() / 120) % 4
	var direction := Input.get_axis("move_left", "move_right")
	velocity.x = direction * SPEED

	if Input.is_action_just_pressed("jump") and is_on_floor():
		_jump()
	elif direction == 0.0:
		set_state(State.IDLE)


func _handle_jump() -> void:
	_sprite.frame = 12
	velocity.x = Input.get_axis("move_left", "move_right") * SPEED


func _jump() -> void:
	velocity.y = JUMP_SPEED
	set_state(State.JUMP)


func _sync_air_state() -> void:
	if not is_on_floor():
		set_state(State.JUMP)
	elif current_state == State.JUMP:
		set_state(State.RUN if velocity.x != 0.0 else State.IDLE)


func _update_flip() -> void:
	if velocity.x != 0.0:
		_sprite.flip_h = velocity.x < 0.0
