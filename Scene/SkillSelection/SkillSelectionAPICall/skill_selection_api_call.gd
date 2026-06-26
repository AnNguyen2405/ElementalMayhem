extends Node

#Relative URL
#Request from API server
signal skill_data_ready(skill_name: String, icon_url: String)
signal skill_image_ready(downloaded_texture: ImageTexture)
signal skills_list_ready(skills_list: Array)

@onready var api_request = $APIRequest

# built-in function
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	api_request.request_completed.connect(on_api_response_received)
	request_skill()
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


# 1. Request for Skill
func request_skill() -> void:
	skill_data_ready.emit("Loading...", "")
	#var api_url = "http://127.0.0.1:8000/skill"
	var api_url = "https://godot-game-api.azurewebsites.net/skill"
	api_request.request(api_url)

#2. FastAPI sends back the JSON data
# The name may get rendered first
func on_api_response_received(result, response_code, headers, body):
	if response_code == 200:
		# Parse the JSON string into a Godot Dictionary
		
		var json_string = body.get_string_from_utf8()
		var response_list = JSON.parse_string(json_string) # This is now a Dictionary
		
		# Extract metadata
		
		# Loop through the actual skills array safely
		#for skill in skills_list:
			#print("Skill Available: ", skill["skill_name"])
		CharacterManager.skill_list = response_list
		skills_list_ready.emit(response_list)
		# Now that we have the URL, start downloading the image!
		#image_request.request(image_url)
	else:
		print("API Error. Code: ", response_code)
		skill_data_ready.emit("Error Loading Skill", "")

# 4. Change scene to another scene
func change_scene():
	api_request.cancel_request()
	get_tree().change_scene_to_file("res://Scene/Gameplay/gameplay.tscn")
