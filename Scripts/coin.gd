extends Area2D
@onready var coin_rec_audio: AudioStreamPlayer = $"../CoinRecAudio"
signal coin_collected
func _on_body_entered(body: Node2D) -> void :
	Global.score += 10
	coin_rec_audio.play()
	emit_signal("coin_collected")
	queue_free()
