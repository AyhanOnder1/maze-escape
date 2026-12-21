extends Node

# The SilentWolf API key is private, so it is not in this repository.
# To connect the leaderboard, create res://Scripts/leaderboard_key.gd containing:
#   const API_KEY = "your key"
const KEY_FILE = "res://Scripts/leaderboard_key.gd"

func load_api_key() -> String:
	if ResourceLoader.exists(KEY_FILE):
		return load(KEY_FILE).API_KEY
	return ""

var score: int = 0
var player_name: String

func _ready() -> void :
	SilentWolf.configure({
		"api_key": load_api_key(), 
		"game_id": "mazerunners", 
		"log_level": 1
	})

	SilentWolf.configure_scores({
		"open_scene_on_close": "res://Scenes/main_menu.tscn"
	})
