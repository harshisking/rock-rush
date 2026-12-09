extends Node2D
 
func _ready():
	$FinalScoreLabel.text = "FINAL SCORE: " + str(GameState.score)
	$RetryButton.pressed.connect(_on_retry_pressed)
	$LevelSelectButton.pressed.connect(_on_level_select_pressed)
	
func _on_retry_pressed():
		get_tree().change_scene_to_file("res://scenes/main.tscn")
	
func _on_level_select_pressed():
		get_tree().change_scene_to_file("res://scenes/tests/test_level_select.tscn")
