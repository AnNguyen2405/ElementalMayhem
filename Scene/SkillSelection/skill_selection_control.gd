extends Node

signal skills_list_ready(skills_list: Array)

# Assignment done in the GUI, otherwise create via get_node()
@export var skill_selection_api_call: Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	skill_selection_api_call.skills_list_ready.connect(on_data_received)
	request_skill()
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func request_skill():
	skill_selection_api_call.request_skill()
	
func on_data_received(skills_list):
	print("Function from controller received the signal!")
	for skill in skills_list:
		print("Skill Available: ", skill["name"],": ", skill["description"])
	skills_list_ready.emit(skills_list)
	
