extends Node2D

const TOMATO := preload("res://scenes/hazard_tomato.tscn")
const DRUMSTICK := preload("res://scenes/hazard_drumstick.tscn")
const POISON := preload("res://scenes/hazard_poison.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameState.level_started.connect(func(l): print("level started: ", l))
	GameState.level_completed.connect(func(l): print("level completed: ", l))
	GameState.player_died.connect(func(): print("player died"))
	GameState.game_won.connect(func(): print("game won"))
	GameState.lives_changed.connect(func(n): print("lives: ", n))
	GameState.start_level(10)
	GameState.time_left = 5.0
	var timer := Timer.new()
	timer.wait_time = 1.0
	timer.autostart = true
	timer.timeout.connect(_spawn)
	add_child(timer)

func _spawn() -> void:
	var hazards = GameState.get_allowed_hazards(GameState.volume).pick_random()
	var hazard_dict := {"tomato":TOMATO, "drumstick":DRUMSTICK, "poison":POISON}
	
	var h = hazard_dict[hazards].instantiate()
	h.setup(60)
	h.position = Vector2(randf_range(10,310), 150)
	add_child(h)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and event.keycode == KEY_H:
		AudioManager.play_sfx("hit")
