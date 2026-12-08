extends "res://scenes/hazard.gd"

@export var slow_duration := 3.0

func _on_body_entered(body: Node) -> void:
	if body.has_method("apply_slow"):
		body.apply_slow(slow_duration)
		queue_free()
