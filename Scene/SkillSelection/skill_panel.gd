extends PanelContainer

class_name SkillCard

@onready var icon_rect: TextureRect =  $SkillPanelMargin/SkillButton/SkillHbox/SkillIconTexture
@onready var name_label: Label = $SkillPanelMargin/SkillButton/SkillHbox/SkillVbox/SkillName_Cost/SkillNameLabel
@onready var desc_label: Label = $SkillPanelMargin/SkillButton/SkillHbox/SkillVbox/SkillDescription
@onready var cost_label: Label = $SkillPanelMargin/SkillButton/SkillHbox/SkillVbox/SkillName_Cost/SkillCostLabel
@onready var skill_button: Button = $SkillPanelMargin/SkillButton

@export var skill_button_controller: Node
# Public function called by the grid engine to inject data

var my_shared_group: ButtonGroup = preload("res://Scene/SkillSelection/SkillButtonGroup.tres")

func setup_card(skill_name: String, cost: int, description: String) -> void:
	skill_button.button_group = my_shared_group
	skill_button.toggle_mode = true
	name_label.text = skill_name
	desc_label.text = description
	cost_label.text = str(cost)
	
	# Load the image and assign it onto the TextureRect layout

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_skill_button_pressed() -> void:
	skill_button_controller.set_selected_skill(name_label.text)
