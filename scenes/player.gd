extends CharacterBody2D

@export var speed:float = 70.0
var invincible := false
var speed_multiplier := 1.0
var slow_id = 0
@onready var sprite: AnimatedSprite2D = %AnimatedSprite2D #we got the asset broo

const MIN_POS := Vector2(8,36)
const MAX_POS := Vector2(312, 144)

func _ready() -> void:
	sprite.play("right") # Default face
	add_to_group("player")

func _physics_process(delta: float) -> void:
	var dir := Input.get_vector("move_left", "move_right", "move_up", "move_down") # Direction
	velocity = dir * speed * speed_multiplier
	move_and_slide()
	
	if dir.x > 0:
		sprite.play("right")
	elif dir.x < 0:
		sprite.play("left")
	
	global_position = global_position.clamp(MIN_POS, MAX_POS)

func take_hit() -> void:
	if invincible:
		return
	invincible = true
	
	Engine.time_scale = 0.05
	await get_tree().create_timer(0.05, true, false, true).timeout
	Engine.time_scale = 1
	var gs = get_node_or_null("/root/GameState")
	gs.request_screen_shake.emit(2.0, 0.2)
	AudioManager.play_sfx("hit")
	
	if gs:
		gs.damage_player(1) 
		
	var tween := create_tween().set_loops(5)
	tween.tween_property(sprite, "modulate:a", 0.2, 0.1)
	tween.tween_property(sprite, "modulate:a", 1.0, 0.1)
	await tween.finished
	invincible = false 

func apply_slow(duration: float = 3.0) -> void:
	slow_id += 1 
	var my_id = slow_id
	speed_multiplier = 0.5
	sprite.modulate = Color(0.4,1.0,0.4, sprite.modulate.a) # Green Yucky Color
	
	await get_tree().create_timer(duration).timeout
	
	if my_id == slow_id:
		speed_multiplier = 1.0
		sprite.modulate = Color(1,1,1, sprite.modulate.a)
