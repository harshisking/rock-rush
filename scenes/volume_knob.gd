extends Node2D

signal level_changed(new_level:int)

const MIN_LEVEL := 1
const MAX_LEVEL := 10
const START_ANGLE := -135.0
const ANGLE_STEP := 30.0
const TICK_RADIUS := 38.0
const COLOR_LIT := Color("#f5d33a")
const COLOR_DIM := Color("#4a4560")

var level:int = 1
var _ticks: Array[ColorRect] = []
var _tween: Tween

@onready var knob: Node2D = $Knob
@onready var ticks_holder:Node2D = $Ticks
@onready var level_label:Label = $LevelLabel 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	level = clampi(GameState.selected_level, MIN_LEVEL, MAX_LEVEL)
	_build_ticks()
	_refresh(false)
	
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("move_left"):
		_change_level(-1)
	elif event.is_action_pressed("move_right"):
		_change_level(1)

func _change_level(step:int) -> void:
	var new_level := clampi(level+step, MIN_LEVEL, MAX_LEVEL)
	if new_level == level:
		return
	level = new_level
	AudioManager.play_sfx("tick")
	_refresh(true)
	level_changed.emit(level)

func _angle_for(lvl:int)->float:
	return START_ANGLE + (lvl - 1)*ANGLE_STEP

func _build_ticks()->void:
	for i in MAX_LEVEL:
		var t := ColorRect.new()
		t.size = Vector2(4,4)
		var dir := Vector2.UP.rotated(deg_to_rad(_angle_for(i+1)))
		t.position = dir * TICK_RADIUS - t.size/2.0
		ticks_holder.add_child(t)
		_ticks.append(t)
		
func _refresh(animate:bool)-> void:
	GameState.selected_level = level
	
	level_label.text = str(level)
	
	for i in _ticks.size():
		_ticks[i].color = COLOR_LIT if i < level else COLOR_DIM
	var target := _angle_for(level)
	if _tween:
		_tween.kill()
	
	if animate:
		_tween = create_tween()
		_tween.tween_property(knob,"rotation_degrees", target, 0.12)
	else:
		knob.rotation_degrees = target
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
