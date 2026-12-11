extends Node2D

const PIXEL_FONT = preload("res://fonts/PressStart2P-Regular.ttf")

func _ready():
	for level in range(1,11):
		var button = Button.new()
		button.text = str(level)
		button.custom_minimum_size = Vector2(44,30)
		button.add_theme_font_override("font", PIXEL_FONT)
		button.add_theme_font_size_override("font_size", 12)
		button.pressed.connect(_select_level.bind(level))
		$LevelGrid.add_child(button)
func _select_level(level: int):
	GameState.selected_level = level
	get_tree().change_scene_to_file("res://scenes/main.tscn")
