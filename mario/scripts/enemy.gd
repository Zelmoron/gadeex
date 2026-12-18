extends CharacterBody2D

@export var speed := 60.0
@export var patrol_distance := 100.0

const GRAVITY := 1300.0
const STOMP_OFFSET_Y := 10.0

var _direction := -1

@onready var _start_x := position.x
@onready var _hitbox: Area2D = $Hitbox
@onready var _sprite: Sprite2D = $Sprite


func _ready() -> void:
	_hitbox.body_entered.connect(_on_hitbox_body_entered)


func _physics_process(delta: float) -> void:
	_update_patrol_direction()
	_sprite.flip_h = _direction > 0
	velocity.x = _direction * speed
	velocity.y += GRAVITY * delta
	move_and_slide()


func _update_patrol_direction() -> void:
	if is_on_wall():
		_direction = -_direction
	elif position.x < _start_x - patrol_distance:
		_direction = 1
	elif position.x > _start_x + patrol_distance:
		_direction = -1


func _on_hitbox_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player"):
		return
	if body.velocity.y > 0.0 and body.position.y < position.y - STOMP_OFFSET_Y:
		body.bounce()
		queue_free()
	else:
		body.die()
