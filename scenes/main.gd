extends Node2D

const HAZARDS = {
"tomato": preload("res://scenes/hazard_tomato.tscn"),
"drumstick": preload("res://scenes/hazard_drumstick.tscn"),
"poison": preload("res://scenes/hazard_poison.tscn")
}
@onready var spawn_timer: Timer = $Timer
func _ready() ->void:
	spawn_timer.timeout.connect(spawn_hazard)
	GameState.start_level(maxi(1, GameState.selected_level))
	spawn_timer.start(GameState.get_spawn_interval())
	
func spawn_hazard() -> void:
	var points: Array[Node] = get_tree().get_nodes_in_group("spawn_points")

	if points.is_empty():
		return

	var point: Marker2D = points.pick_random()
	var allowed = GameState.get_allowed_hazards(GameState.volume)
	if allowed.is_empty():
		return
	var hazard_name = allowed.pick_random()
	var hazard_scene: PackedScene = HAZARDS[hazard_name]
	var hazard = hazard_scene.instantiate()
	
	hazard.setup(GameState.get_hazard_speed())
	add_child(hazard)
	hazard.global_position = point.global_position
	spawn_timer.wait_time = GameState.get_spawn_interval()
	
