extends Node

const MAX_VOLUME := 11
const START_LIVES := 3
const EARLY_TIME := 30.0
const MID_TIME := 40.0
const HIGH_TIME := 45.0
const TIME_11 := 45.0

var selected_level:int
var volume:int
var score: int = 0
var lives: int = START_LIVES
var time_left: float = 0.0
var running: bool = false


signal level_started(level:int)
signal level_completed(level:int)
signal volume_changed(new_volume:int)
signal score_changed(new_score:int)
signal lives_changed(new_lives:int)
signal volume_11_revealed
signal player_died
signal game_won
signal request_screen_shake(strength:float, duration:float)


func start_level(level:int)->void:
	Engine.time_scale = 1
	selected_level = level
	volume = selected_level
	lives = START_LIVES
	score = 0
	time_left = get_level_duration(selected_level)
	running = true
	level_started.emit(selected_level)
	volume_changed.emit(volume)
	score_changed.emit(score)
	lives_changed.emit(lives)
	
	if level == 11:
		volume_11_revealed.emit()
	
	
	
func add_score(n:int) -> void:
	if not running:
		return
	score += n
	score_changed.emit(score)
	

func damage_player(n:int = 1) -> void:
	if not running:
		return
	lives = max(lives - n, 0)
	lives_changed.emit(lives)
	if lives == 0:
		running = false
		time_left = 0
		player_died.emit()

func get_hazard_speed() -> float:
	return 40.0 + (10.0 * volume)

func get_spawn_interval() -> float:
	return lerpf(1.5,0.3,(volume -1)/10.0)

func get_level_duration(level:int) ->float:
	match level:
		1,2,3:
			return EARLY_TIME
		4,5,6:
			return MID_TIME
		7,8,9,10:
			return HIGH_TIME
		11:
			return TIME_11
		_:
			return MID_TIME
			

func _process(delta: float) -> void:
	if not running:
		return
	time_left -= delta
	if time_left <= 0:
		_finish_level()
		
func _finish_level()->void:
	running = false
	
	for h in get_tree().get_nodes_in_group("hazards"):
		h.queue_free()
	
	if selected_level == 11:
		game_won.emit()
	else:
		level_completed.emit(selected_level)


func get_allowed_hazards(level:int)-> Array:
	match level:
		1,2,3:
			return ["tomato"]
		4,5,6:
			return["tomato","drumstick"]
		_:
			return ["tomato","drumstick","poison"]
