extends Node

signal data_populated
@onready var loot_request = $LootRequest

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	loot_request.request_completed.connect(on_api_response_received)
	request_skill()
	pass # Replace with function body.

# 1. Request for Skill
func request_skill() -> void:
	#var api_url = "http://127.0.0.1:8000/loot"
	var api_url = "https://godot-game-api.azurewebsites.net/loot"
	loot_request.request(api_url)

#2. FastAPI sends back the JSON data
# The name may get rendered first
func on_api_response_received(result, response_code, headers, body):
	if response_code == 200:
		# Parse the JSON string into a Godot Dictionary
		var json_string = body.get_string_from_utf8()
		var response_array = JSON.parse_string(json_string)
		
		#for weapon in response_array:
			#print("Weapons: ", weapon["name"])
		LootManager.loot_array = response_array
		LootManager.data_populated.emit()
		print("Loot populated!")
	else:
		print("API Error. Code: ", response_code)
