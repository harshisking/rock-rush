extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameState.level_completed.connect(_level_completed)
	GameState.player_died.connect(_on_player_death)
	GameState.game_won.connect(_on_game_won)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _level_completed(level: int) -> void:
	if level < 10:
		get_tree().change_scene_to_file("res://scenes/tests/test_level_completed.tscn")
		await get_tree().create_timer(1.5).timeout
		get_tree().change_scene_to_file("res://scenes/tests/test_level_select.tscn")

func _on_player_death() -> void:
	await get_tree().create_timer(1.5).timeout
	get_tree().change_scene_to_file("res://scenes/tests/test_game_over.tscn")

func _on_game_won()->void:
	await get_tree().create_timer(1.5).timeout
	get_tree().change_scene_to_file("res://scenes/tests/test_game_won.tscn")
