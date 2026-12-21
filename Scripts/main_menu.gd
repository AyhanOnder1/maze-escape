extends Node2D
@onready var button_4: Button = $Button4
@onready var button_5: Button = $Button5

func _ready() -> void :
	MenuMusic.play_music_level()
	update_music()
	update_button_visibility()
func update_button_visibility() -> void :
	if SoundScript.sound == true:
		button_4.show()
		button_5.hide()
	else:
		button_4.hide()
		button_5.show()
func _process(delta: float) -> void :
	update_music()

func update_music() -> void :
	if MenuMusic.Music == true:
		if not MenuMusic.playing:
			MenuMusic.play()
	else:
		if MenuMusic.playing:
			MenuMusic.stop()


func _on_soundclosing_pressed() -> void :
	MenuMusic.Music = false
	SoundScript.sound = false
	update_button_visibility()



func _on_soundopening_pressed() -> void :
	MenuMusic.Music = true
	SoundScript.sound = true
	update_button_visibility()
