extends Node2D
@onready var coin_rec_audio: AudioStreamPlayer = $CoinRecAudio
@onready var big_coin_rec_audio: AudioStreamPlayer = $BigCoinRecAudio
@onready var level_music_2: AudioStreamPlayer = $LevelMusic2

func _on_exit_area_body_entered(body: Node2D) -> void :
	if body.is_in_group("Player"):
		get_tree().change_scene_to_file("res://Scenes/control_2.tscn")
@export var cooldown_time: int = 60
var time_left: int = cooldown_time
@onready var cooldown_label = $Label
func _ready():
	if level_music_2 and level_music_2.stream:
		level_music_2.stream.loop = true
	level_music_2.play()
	if MenuMusic.Music == false:
		coin_rec_audio.stream = null
		big_coin_rec_audio.stream = null
		level_music_2.stream = null
	if ArrowBtns.canvas_group == true:
		$CanvasGroup.show()
	MenuMusic.stop()
	$CooldownTimer.start()
	update_timer_label()
func _process(delta):
	if $CooldownTimer.time_left > 0:
		time_left = int($CooldownTimer.time_left)
		update_timer_label()
func _on_cooldown_timer_timeout() -> void :
	get_tree().change_scene_to_file("res://Scenes/control.tscn")
func update_timer_label():
	cooldown_label.text = str(time_left) + "s"


func _on_key_body_entered(body: Node2D) -> void :
	if body.is_in_group("Player"):
		$KeyPickUpSound.play()
		$Key.queue_free()
		await $KeyPickUpSound.finished
		$UnlockSound.play()
		$StaticBody2D.hide()
		$"ExitSign(2)".show()
		$StaticBody2D / CollisionShape2D.set_deferred("disabled", true)
