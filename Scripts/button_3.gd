extends Button
@onready var audio_stream_player: AudioStreamPlayer = $"../AudioStreamPlayer"

func _on_pressed() -> void :
	audio_stream_player.play()
	await audio_stream_player.finished
	get_tree().change_scene_to_file("res://addons/silent_wolf/Scores/Leaderboard.tscn")
	Global.score = 0
