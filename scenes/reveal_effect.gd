extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Flash.modulate.a = 0
	GameState.volume_11_revealed.connect(_on_reveal)

func _on_reveal():
	print("Volume 11 revealed")
	GameState.request_screen_shake.emit(7.0, 0.6)
	$Flash.modulate.a = 0.7
	
	var tween := create_tween().set_loops(1)
	tween.tween_property($Flash, "modulate:a", 0.0, 1.0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
