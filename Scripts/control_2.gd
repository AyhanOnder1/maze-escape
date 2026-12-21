extends Control
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var line_edit_2: LineEdit = $LineEdit2
@onready var game_win: AudioStreamPlayer = $GameWin
var player_name = Global.player_name
var score = Global.score
func _ready() -> void :
	game_win.play()
	$Label2.text = "Final Score: " + str(Global.score)
	$LineEdit.virtual_keyboard_type = LineEdit.KEYBOARD_TYPE_DEFAULT
	$LineEdit.focus_mode = Control.FOCUS_ALL
	$LineEdit.grab_focus()
	if MenuMusic.Music == false:
		game_win.stream = null
	else:
		game_win.play()
var pressed: bool = false
func _process(delta: float) -> void :
	if not pressed and Input.is_action_just_pressed("Enter"):
		if $LineEdit.text != "":
			pressed = true
			audio_stream_player.play()
			$SubmitBtn.hide()
			$PlayAgainB.show()
			$MenuB.show()
			$LineEdit.hide()
			$SkipB.hide()
			$Label2.hide()
			$Panel.hide()
		player_name = $LineEdit.text
		var sw_result: Dictionary = await SilentWolf.Scores.save_score(player_name, score).sw_save_score_complete
		print("Score persisted successfully: " + str(sw_result.score_id))
		sw_result = await SilentWolf.Scores.get_scores().sw_get_scores_complete
		print("Scores: " + str(sw_result.scores))
		$Label3.show()
		$Timer.start()
func _on_submit_btn_pressed() -> void :
	audio_stream_player.play()
	if $LineEdit.text != "":
		$SubmitBtn.hide()
		$PlayAgainB.show()
		$MenuB.show()
		$LineEdit.hide()
		$SkipB.hide()
		$Label2.hide()
		$Panel.hide()
		player_name = $LineEdit.text
		var sw_result: Dictionary = await SilentWolf.Scores.save_score(player_name, score).sw_save_score_complete
		print("Score persisted successfully: " + str(sw_result.score_id))
		sw_result = await SilentWolf.Scores.get_scores().sw_get_scores_complete
		print("Scores: " + str(sw_result.scores))
		$Label3.show()
		$Timer.start()


func _on_skip_b_pressed() -> void :
	audio_stream_player.play()
	await audio_stream_player.finished
	$PlayAgainB.show()
	$MenuB.show()
	$SubmitBtn.hide()
	$LineEdit.hide()
	$SkipB.hide()
	$Label2.hide()
	$Panel.hide()


func _on_timer_timeout() -> void :
	$Label3.hide()
