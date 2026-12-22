class_name Player
extends CharacterBody2D

signal died

enum State { IDLE, RUN, JUMP }

const WALK_SPEED := 220.0
const RUN_SPEED := 300.0
const JUMP_SPEED := -520.0
const BOUNCE_SPEED := -350.0
const GRAVITY := 1300.0
const FALL_LIMIT_Y := 700.0

var current_state: State = State.IDLE
var _is_dead := false

@onready var _sprite: AnimatedSprite2D = $Sprite


func _ready() -> void:
	set_state(State.IDLE)


func _physics_process(delta: float) -> void:
	velocity.y += GRAVITY * delta

	var speed := WALK_SPEED
	if Input.is_action_pressed("run"):
		speed = RUN_SPEED
	velocity.x = Input.get_axis("move_left", "move_right") * speed

	match current_state:
		State.IDLE:
			_handle_idle()
		State.RUN:
			_handle_run()
		State.JUMP:
			_handle_jump()

	_update_flip()
	move_and_slide()
	_check_blocks()
	_sync_air_state()

	if position.y > FALL_LIMIT_Y:
		die()


func _check_blocks() -> void:
	for i in get_slide_collision_count():
		var collision := get_slide_collision(i)
		var block := collision.get_collider()
		if collision.get_normal() == Vector2.DOWN and block.is_in_group("breakable"):
			block.queue_free()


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
	_sprite.play("idle")
	set_physics_process(false)


func _handle_idle() -> void:
	_sprite.play("idle")
	if Input.is_action_just_pressed("jump") and is_on_floor():
		_jump()
	elif velocity.x != 0.0:
		set_state(State.RUN)


func _handle_run() -> void:
	if Input.is_action_pressed("run"):
		_sprite.play("run")
	else:
		_sprite.play("walk")

	if Input.is_action_just_pressed("jump") and is_on_floor():
		_jump()
	elif velocity.x == 0.0:
		set_state(State.IDLE)


func _handle_jump() -> void:
	if velocity.y < 0:
		_sprite.play("jump")
	else:
		_sprite.play("fall")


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
