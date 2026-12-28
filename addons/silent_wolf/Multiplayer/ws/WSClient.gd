extends Node

const SWLogger = preload("res://addons/silent_wolf/utils/SWLogger.gd")


@export var websocket_url = "wss://ws.silentwolfmp.com/server"
@export var ws_room_init_url = "wss://ws.silentwolfmp.com/init"

signal ws_client_ready




func _ready():
	SWLogger.debug("Entering MPClient _ready function")

















func _closed(was_clean = false):


	SWLogger.debug("WS connection closed, clean: " + str(was_clean))
	set_process(false)

func _connected(proto = ""):



	print("Connected with protocol: ", proto)







func _on_data():





	pass

func _process(delta):



	pass



func send_to_server(message_type, data):
	data["message_type"] = message_type
	print("Sending data to server: " + str(data))



func init_mp_session(player_name):
	print("WSClient init_mp_session, sending initialisation packet to server")
	var init_packet = {
		"player_name": player_name
	}
	return send_to_server("init", init_packet)


func create_room():
	pass
