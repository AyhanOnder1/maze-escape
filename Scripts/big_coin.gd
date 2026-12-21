extends Area2D
@onready var big_coin_rec_audio: AudioStreamPlayer = $"../BigCoinRecAudio"
signal coin_collected
func _on_body_entered(body: Node2D) -> void :
	Global.score += 50
	big_coin_rec_audio.play()
	emit_signal("coin_collected")
	queue_free()
