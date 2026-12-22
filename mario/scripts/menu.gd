extends Control


func _ready() -> void:
	$Play.pressed.connect(_on_play_pressed)
	$Exit.pressed.connect(_on_exit_pressed)
	$Play.grab_focus()


func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")


func _on_exit_pressed() -> void:
	get_tree().quit()
