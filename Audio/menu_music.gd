extends AudioStreamPlayer
const MAIN_MENU_MUSIC = preload("res://Audio/MainMenuMusic.mp3")
var Music = true
func _play_music(music: AudioStream, volume: float = 0.0):
	if self.stream == music:
		return
	self.stream = music
	self.volume_db = volume
	play()

func play_music_level():
	_play_music(MAIN_MENU_MUSIC)
