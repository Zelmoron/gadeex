extends Node2D

const LAUNCH_POINT := Vector2(184, 364)
const MAX_PULL := 118.0
const POWER := 10.0
const BIRD_SCENE := preload("res://bird.tscn")

@onready var bird: RigidBody2D = $Bird
@onready var camera: Camera2D = $Camera2D
@onready var bands: Line2D = $Slingshot/Bands

var dragging := false
var flying := false
var shots := 4


func _ready() -> void:
	$UI/Menu/Start.pressed.connect($UI/Menu.hide)
	$UI/HUD/Menu.pressed.connect(get_tree().reload_current_scene)
	$UI/Menu/Retry.pressed.connect(get_tree().reload_current_scene)
	$ShotTimer.timeout.connect(_next_shot)
	update_hud()


func _input(event: InputEvent) -> void:
	if $UI/Menu.visible or flying:
		return
	if event is InputEventMouseMotion and dragging:
		aim(make_input_local(event).position)
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			dragging = make_input_local(event).position.distance_to(bird.position) < 30
		elif dragging:
			aim(make_input_local(event).position)
			dragging = false
			shoot()


func aim(mouse: Vector2) -> void:
	bird.position = LAUNCH_POINT + (mouse - LAUNCH_POINT).limit_length(MAX_PULL)


func shoot() -> void:
	var pull := LAUNCH_POINT - bird.position
	bird.position = LAUNCH_POINT
	if pull.length() < 10:
		return
	shots -= 1
	flying = true
	bird.freeze = false
	bird.linear_velocity = pull * POWER
	$ShotTimer.start()


func _physics_process(_delta: float) -> void:
	bands.set_point_position(1, LAUNCH_POINT if flying else bird.position)
	camera.position.x = bird.position.x
	camera.position.y = minf(270, bird.position.y + 160)
	update_hud()
	if not $UI/Menu.visible and $Blocks.get_child_count() == 0:
		finish("Все блоки разбиты!")


func _next_shot() -> void:
	if shots == 0:
		finish("Попытки закончились")
		return
	bird.queue_free()
	bird = BIRD_SCENE.instantiate()
	bird.position = LAUNCH_POINT
	add_child(bird)
	flying = false


func update_hud() -> void:
	$UI/HUD/Status.text = "Снаряды: %d    Блоки: %d" % [shots, $Blocks.get_child_count()]
	$UI/HUD/Hint.visible = not flying


func finish(message: String) -> void:
	$ShotTimer.stop()
	$UI/Menu/Title.text = message
	$UI/Menu/Hint.hide()
	$UI/Menu/Start.hide()
	$UI/Menu/Retry.show()
	$UI/Menu.show()
