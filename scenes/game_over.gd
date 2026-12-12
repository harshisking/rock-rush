extends Node2D

var level_retry:int 

func _ready():
	$FinalScoreLabel.text = "FINAL SCORE: " + str(GameState.score)
	$RetryButton.pressed.connect(_on_retry_pressed)
	$LevelSelectButton.pressed.connect(_on_level_select_pressed)
	
func _on_retry_pressed():
	level_retry = GameState.selected_level
	if level_retry < 10:
		get_tree().change_scene_to_file("res://scenes/main.tscn")
	else:
		GameState.start_level(10)
		get_tree().change_scene_to_file("res://scenes/main.tscn")
	
func _on_level_select_pressed():
		get_tree().change_scene_to_file("res://scenes/level_select.tscn")
