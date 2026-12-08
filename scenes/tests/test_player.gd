extends Node2D

const HAZARDS := [preload("res://scenes/hazard_tomato.tscn"), preload("res://scenes/hazard_drumstick.tscn"), preload("res://scenes/hazard_poison.tscn")]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameState.level_started.connect(func(l): print("level started: ", l))
	GameState.level_completed.connect(func(l): print("level completed: ", l))
	GameState.player_died.connect(func(): print("player died"))
	GameState.game_won.connect(func(): print("game won"))
	GameState.lives_changed.connect(func(n): print("lives: ", n))
	GameState.start_level(11)
	var timer := Timer.new()
	timer.wait_time = 1.0
	timer.autostart = true
	timer.timeout.connect(_spawn)
	add_child(timer)

func _spawn() -> void:
	var h = HAZARDS.pick_random().instantiate()
	h.setup(60)
	h.position = Vector2(randf_range(10,310), 150)
	add_child(h)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
