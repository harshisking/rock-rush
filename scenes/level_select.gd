extends Node2D

const PIXEL_FONT = preload("res://fonts/PressStart2P-Regular.ttf")

func _ready():
	AudioManager.play_menu_music()
	$StartButton.pressed.connect(_start_game)
	
func _start_game():
	get_tree().change_scene_to_file("res://scenes/main.tscn")

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("confirm"):
		_start_game()
