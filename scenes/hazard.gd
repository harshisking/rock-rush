extends Area2D

@export var speed:float = 70.0
@export var speed_factor: float = 1.0 
var direction:Vector2 = Vector2.UP

const BACK_WALL_Y := 34 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if not GameState.running:
		queue_free()
		return
	add_to_group("hazards")
	body_entered.connect(_on_body_entered)

func setup(new_speed: float) -> void: # speed setter function
	speed = new_speed * speed_factor
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not GameState.running:
		queue_free()
		return
	position += direction * speed * delta
	if global_position.y <= BACK_WALL_Y:
		_dodged()

func _dodged() -> void:
	var gs = get_node_or_null("/root/GameState") # getting game state safely
	if gs:
		gs.add_score(25) # Calling add_score from game state
	AudioManager.play_sfx("dodge")
	queue_free() # Ending the hazard

func _on_body_entered(body: Node) -> void:
	if body.has_method("take_hit"):
		body.take_hit()
		queue_free()
