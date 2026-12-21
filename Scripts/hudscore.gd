extends Control

func update_score_label() -> void :
	$Label.text = "SCORE: " + str(Global.score)
func _ready() -> void :
	update_score_label()

func _on_coin_collected() -> void :
	update_score_label()


func _on_coin_coin_collected() -> void :
	update_score_label()


func _on_big_coin_coin_collected() -> void :
	update_score_label()
