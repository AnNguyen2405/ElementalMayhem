extends Node

signal player_initialized
signal skill_chosen

var current_player: Node
var current_skill: Node

var selected_skill: String
var skill_list = []

var current_skill_path

var skill_path_list = [
	"res://Scene/Gameplay/entity/scene/Skills/kai_o_ken.tscn",
	"res://Scene/Gameplay/entity/scene/Skills/solid_steel.tscn",
	"res://Scene/Gameplay/entity/scene/Skills/speedforce.tscn",
	"res://Scene/Gameplay/entity/scene/Skills/time_up.tscn",
	"res://Scene/Gameplay/entity/scene/Skills/vampirism.tscn"
]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# assigning skill using loop
	skill_chosen.connect(set_skill)
	player_initialized.connect(assign_skill_to_player)
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func set_skill() -> void:
	match selected_skill:
		"Speedforce":
			current_skill_path = skill_path_list[2]
		"Solid Steel":
			current_skill_path = skill_path_list[1]
		"Vampirism":
			current_skill_path = skill_path_list[4]
		"Kai-O-Ken":
			current_skill_path = skill_path_list[0]
		"Time’s up!":
			current_skill_path = skill_path_list[3]
		_:
			print("Error: Selected Skill not in local assets")
	current_skill = load(current_skill_path).instantiate()
	print(current_skill)

func assign_skill_to_player() -> void:
	if current_skill is Node2D:
		current_player.assign_skill(current_skill)
	print(current_player)
	print(current_skill)
