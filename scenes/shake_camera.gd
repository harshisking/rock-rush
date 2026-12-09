extends Camera2D

var strength := 0.0
var duration:=0.0
var time_left:=0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameState.request_screen_shake.connect(_on_shake)

func _on_shake(new_strength:float, new_duration:float):
	strength=new_strength
	duration=new_duration
	time_left=new_duration

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if time_left <= 0.0:
		return
	time_left -= delta
	if time_left <= 0.0:
		offset = Vector2.ZERO
		return
	
	var fade := time_left/duration
	var amount := strength*fade
	
	offset = Vector2(randf_range(-amount, amount), randf_range(-amount,amount))
