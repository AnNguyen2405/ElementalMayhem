extends Node

signal score_requested
@onready var score_request = $ScoreRequest

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	score_request.request_completed.connect(on_api_response_received)
	request_leaderboard()
	pass # Replace with function body.

# GET HTTP
func request_leaderboard() -> void:
	#var api_url = "http://127.0.0.1:8000/leaderboard"
	var api_url = "https://godot-game-api.azurewebsites.net/leaderboard"
	api_url = api_url + "?index=" + str(Global.ID)
	score_request.request(api_url)
	
# POST HTTP
func update_global_high_score() -> void:
	#var api_url = "http://127.0.0.1:8000/update_leaderboard"
	var api_url = "https://godot-game-api.azurewebsites.net/update_leaderboard"
	# Package your data into a dictionary structure
	var data_payload: Dictionary = {
		"index": Global.ID,
		"score": ScoreManager.global_high_score
	}
	# Convert the dictionary to a string formatted for JSON parsers
	var json_query_string: String = JSON.stringify(data_payload)
	
	# Set your network headers to communicate the body format
	var headers: PackedStringArray = ["Content-Type: application/json"]
	# Execute the request
	var error = score_request.request(
		api_url, 
		headers, 
		HTTPClient.METHOD_POST, 
		json_query_string
	)
	if error != OK:
		print("An error occurred while dispatching the POST thread.")
	
func on_api_response_received(result, response_code, headers, body):
	if response_code == 200:
		# Parse the JSON string into a Godot Dictionary
		var json_string = body.get_string_from_utf8()
		var response_array = JSON.parse_string(json_string)
		var score_tuple = response_array[0]
		
		ScoreManager.global_high_score = score_tuple["Score"]
		ScoreManager.high_score_available.emit()
		
	elif response_code == 201:
		var json_string: String = body.get_string_from_utf8()
		var response_dict = JSON.parse_string(json_string)
		# Confirming success safely via dictionary validation
		if response_dict is Dictionary and response_dict.get("status") == "success":
			print("Server Message: ", response_dict.get("message"))
			# Add any custom code here (e.g., return to main menu, drop UI overlays)
	else:
		print("API Error. Code: ", response_code)
