extends Node2D

func _ready():
	$FinalScoreLabel.text = "FINAL SCORE: " + str(GameState.score)
	$RetryButton.pressed.connect(_on_play_again_pressed)
	$LevelSelectButton.pressed.connect(_on_level_select_pressed)
	 
func _on_play_again_pressed():
		GameState.selected_level = 1
		get_tree().change_scene_to_file("res://scenes/main.tscn")

func _on_level_select_pressed():
	get_tree().change_scene_to_file("res://scenes/level_select.tscn")
		
	
