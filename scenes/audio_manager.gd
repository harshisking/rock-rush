extends Node

const SOUNDS := {
	"hit": "res://audio/sfx_hit.wav",
	"dodge": "res://audio/sfx_dodge.wav",
	"tick": "res://audio/sfx_tick.wav",
	"click": "res://audio/sfx_click.wav",
	"reveal11": "res://audio/sfx_reveal11.wav",
	"died": "res://audio/sfx_died.wav",
	"win": "res://audio/sfx_win.wav",
	"completed":"res://audio/sfx_completed.wav"
}
const MUSIC_PATH := "res://audio/main_music.ogg"
const MENU_MUSIC_PATH := "res://audio/menu_music.ogg"
const SOUND_POOL_SIZE := 6
const MUSIC_DB_NORMAL := -30.0
const MUSIC_DB_FINALE := -23.0

var _pool:Array[AudioStreamPlayer] = []
var _music_player: AudioStreamPlayer
var _menu_player: AudioStreamPlayer
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in SOUND_POOL_SIZE:
		var p := AudioStreamPlayer.new()
		p.bus = "SFX"
		add_child(p)
		_pool.append(p)
	
	_music_player = AudioStreamPlayer.new()
	_music_player.bus = "GameMusic"
	add_child(_music_player)
	
	_menu_player = AudioStreamPlayer.new()
	_menu_player.bus = "MenuMusic"
	add_child(_menu_player)
	
	GameState.level_started.connect(_on_level_started)
	GameState.level_completed.connect(_on_level_completed)
	GameState.player_died.connect(_on_player_died)
	GameState.game_won.connect(_on_game_won)
	GameState.volume_11_revealed.connect(_on_volume_11_revealed)
	
	get_tree().node_added.connect(_on_node_added)


func play_sfx(sound_name:String) -> void:
	if not SOUNDS.has(sound_name):
		push_warning("AudioManager: Unknown sound '%s'" % sound_name)
		return
	var path:String = SOUNDS[sound_name]
	if not ResourceLoader.exists(path):
		push_warning("AudioManager: Missing file "+path)
		return
	var stream := load(path)
	for p in _pool:
		if not p.playing:
			p.stream = stream
			p.play()
			return
	
	_pool[0].stream = stream
	_pool[0].play()
	
func play_music() -> void:
	if _music_player.playing:
		return
	if not ResourceLoader.exists(MUSIC_PATH):
		push_warning("AudioManager: missing music "+MUSIC_PATH)
		return
	_music_player.stream = load(MUSIC_PATH)
	_music_player.play()
	
func play_menu_music()->void:
	if _menu_player.playing:
		return
	if not ResourceLoader.exists(MENU_MUSIC_PATH):
		push_warning("AudioManager: missing music " + MENU_MUSIC_PATH)
		return
	_menu_player.stream = load(MENU_MUSIC_PATH)
	_menu_player.play()

func stop_menu_music()->void:
	_menu_player.stop()
func stop_music() -> void:
	_music_player.stop()
	
# Handling sum signalsssss

func _on_level_started(level:int)->void:
	stop_menu_music()
	play_music()
	if level == 11:
		_set_game_music_db(MUSIC_DB_FINALE,0.3)
	else:
		_set_game_music_db(MUSIC_DB_NORMAL,0.05)

func _on_level_completed(level:int)->void:
	if level < 10:
		stop_music()
		play_sfx("completed") 

func _on_player_died()->void:
	stop_music()
	play_sfx("died")

func _on_game_won()->void:
	stop_music()
	play_sfx("win")

func _on_volume_11_revealed()->void:
	play_sfx("reveal11")

func _set_game_music_db(target_db:float, fade:float) -> void:
	var idx := AudioServer.get_bus_index("GameMusic")
	if idx == -1:
		push_warning("AudioManager: no GameMusic bus")
		return
	
	var tween := create_tween()
	tween.tween_method(
		func(v:float): AudioServer.set_bus_volume_db(idx, v),
		AudioServer.get_bus_volume_db(idx), target_db, fade)

func _on_node_added(node: Node)->void:
	if node is BaseButton:
		node.pressed.connect(_on_any_button_pressed)
		
func _on_any_button_pressed()->void:
	play_sfx("click")
