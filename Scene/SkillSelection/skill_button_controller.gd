extends Node

# Called when the node enters the scene tree for the first time.
func set_selected_skill(skill_name: String):
	Global.selected_skill = skill_name
	CharacterManager.selected_skill = skill_name
	CharacterManager.skill_chosen.emit()
