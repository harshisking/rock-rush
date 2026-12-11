extends Node2D

var level_completed:int

func _ready():
	$FinalScoreLabel.text = "FINAL SCORE: " + str(GameState.score)
	$NextButton.pressed.connect(_on_play_again_pressed)
	$LevelSelectButton.pressed.connect(_on_level_select_pressed)
	level_completed = GameState.selected_level
	 
func _on_play_again_pressed():
		GameState.selected_level = (level_completed+1)
		get_tree().change_scene_to_file("res://scenes/main.tscn")

func _on_level_select_pressed():
	get_tree().change_scene_to_file("res://scenes/level_select.tscn")
