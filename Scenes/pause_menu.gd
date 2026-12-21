extends Control

@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

func resume():
	get_tree().paused = false
	hide()

func pause():
	get_tree().paused = true
	show()

func _process(delta):
	if Input.is_action_just_pressed("Esc") or Input.is_action_just_pressed("Space"):
		if get_tree().paused:
			resume()
		else:
			pause()

func _on_resume_pressed() -> void :
	audio_stream_player.play()
	await audio_stream_player.finished
	resume()

func _on_restart_pressed() -> void :
	audio_stream_player.play()
	await audio_stream_player.finished
	Global.score = 0
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/Level1.tscn")

func _on_menu_pressed() -> void :
	audio_stream_player.play()
	await audio_stream_player.finished
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")

func _on_pause_button_pressed() -> void :
	audio_stream_player.play()
	await audio_stream_player.finished
	if get_tree().paused:
		resume()
	else:
		pause()
