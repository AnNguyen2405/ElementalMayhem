extends Control

# Design idea: View -> Controller -> APICall
# View handles the GUI, whose functionality of buttons and requests
# are handled by Controller
# In View there is a Control object which we can call to activate the 
# logic behind - whose reply is in type "signal"

#test http
@onready var fetch_button = $SkillCenter/Title/FetchSkillButton
@onready var skill_name_label = $SkillBox/SkillNameLabel
@onready var skill_icon_rect = $SkillBox/SkillIconRect

#testing skill box
#preload
const SKILL_CARD_SCENE = preload("res://Scene/SkillSelection/skill_panel.tscn")

# Get a reference to your GridContainer node
@onready var grid_container: GridContainer = $SkillScroll/SkillGrid

# Assignment done in the GUI, otherwise create via get_node()
@export var skill_selection_controller: Node

func _ready() -> void:
	$fade_transition/AnimationPlayer.play("fade_out")
	##binding functions to be handled when receving signals from Controller
	skill_selection_controller.skills_list_ready.connect(populate_skill_menu)
	#testing skill box
	#var skills_data = [
		#{"name": "Fireball", "desc": "Launches a volatile ball of fire dealing high splash damage.", "icon": "res://icons/fireball.png"},
		#{"name": "Shield Wall", "desc": "Summons a reinforced magical barrier that absorbs incoming projectiles.", "icon": "res://icons/shield.png"},
		#{"name": "Swift Dash", "desc": "Instantly teleport a short distance forwards to dodge obstacles.", "icon": "res://icons/dash.png"}
	#]
	#populate_skill_menu(skills_data)

func populate_skill_menu(skills_list: Array) -> void:
	# Clear out any existing placeholder editor items safely
	for child in grid_container.get_children():
		child.queue_free()
		
	# Loop through your collection data source
	for data in skills_list:
		# 1. Clone the PackedScene into a live object instance
		var new_card = SKILL_CARD_SCENE.instantiate() as SkillCard
		
		# 2. Add the child directly into the GridContainer hierarchy
		grid_container.add_child(new_card)
		
		# 3. Safely pass structural parameter data to configure text and graphics
		new_card.setup_card(data["name"], data["cost"], data["description"])

func _on_next_pressed() -> void:
	get_tree().change_scene_to_file("res://Scene/Gameplay/CompleteGameplay.tscn")
