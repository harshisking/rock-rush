extends CanvasLayer

func _process(delta: float) -> void:
	$ScoreLabel.text = "SCORE" +str(GameState.score)
	$LevelLabel.text = "LEVEL:" +str(GameState.selected_level)
	$TimerLabel.text = "TIME:" +str(ceili(maxf(GameState.time_left,0.0)))
