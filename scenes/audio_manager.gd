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
const SOUND_POOL_SIZE := 6

var _pool:Array[AudioStreamPlayer] = []
var _music_player: AudioStreamPlayer
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in SOUND_POOL_SIZE:
		var p := AudioStreamPlayer.new()
		p.bus = "SFX"
		add_child(p)
		_pool.append(p)
	
	_music_player = AudioStreamPlayer.new()
	_music_player.bus = "Music"
	add_child(_music_player)
	
	GameState.level_started.connect(_on_level_started)
	GameState.level_completed.connect(_on_level_completed)
	GameState.player_died.connect(_on_player_died)
	GameState.game_won.connect(_on_game_won)
	GameState.volume_11_revealed.connect(_on_volume_11_revealed)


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
	
func stop_music() -> void:
	_music_player.stop()
	
# Handling sum signalsssss

func _on_level_started(_level:int)->void:
	play_music()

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
