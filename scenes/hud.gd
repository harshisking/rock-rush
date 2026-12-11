extends CanvasLayer

func _process(delta: float) -> void:
	$ScoreLabel.text = str(GameState.score)
	$LevelLabel.text = str(GameState.selected_level)
	$TimerLabel.text = str(ceili(maxf(GameState.time_left,0.0)))
