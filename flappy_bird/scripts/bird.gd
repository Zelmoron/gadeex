extends CharacterBody2D

@onready var animation: AnimationPlayer = $AnimationPlayer

const GRAVITY = 1200
const JUMP_SPEED = -400

var started: bool = false

func _ready() -> void:
	animation.play("fly")


func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		started = true
		velocity.y = JUMP_SPEED

	if started:
		velocity.y += GRAVITY * delta

	if position.y < 0:
		position.y = 0
		velocity.y = 0

	move_and_slide()
