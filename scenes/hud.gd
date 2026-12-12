extends CanvasLayer
const FULL_HEART = preload("res://art/heart_full.png (2).png")
const EMPTY_HEART = preload("res://art/heart_empty.png.png")
func _process(delta: float) -> void:
	$ScoreLabel.text = str(GameState.score)
	$LevelLabel.text = str(GameState.selected_level)
	$TimerLabel.text = str(ceili(maxf(GameState.time_left,0.0)))
	if GameState.lives >=1:
		$Heart1.texture = FULL_HEART
	else:
		$Heart1.texture = EMPTY_HEART
	if GameState.lives >=2:
		$Heart2.texture = FULL_HEART
	else:
		$Heart2.texture = EMPTY_HEART
	if GameState.lives >=3:
		$Heart3.texture = FULL_HEART
	else:
		$Heart3.texture = EMPTY_HEART
