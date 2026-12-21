extends Control
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var game_over_audio: AudioStreamPlayer = $GameOverAudio
@onready var line_edit_2: LineEdit = $LineEdit2
var score = Global.score
func _ready() -> void :
	$Label2.text = "Final Score: " + str(Global.score)
	if MenuMusic.Music == false:
		game_over_audio.stream = null
	else:
		game_over_audio.play()
