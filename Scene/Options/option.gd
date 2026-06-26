extends Control

@export var option_controller: Node

func _ready() -> void:
	#option_controller.is_from_pause()
	if (option_controller.is_from_pause()):
		$VBoxContainer/Easy.disabled = true
		$VBoxContainer/Medium.disabled = true
		$VBoxContainer/Hard.disabled = true

func _on_done_pressed() -> void:
	#if get_parent():
		## Asks the parent node to detach this child from the visual screen
		#get_parent().remove_child(self)
	print(get_parent())
	queue_free()
	pass # Replace with function body.

func _on_easy_pressed() -> void:
	option_controller.set_difficulty("Easy")
	pass # Replace with function body.

func _on_medium_pressed() -> void:
	option_controller.set_difficulty("Medium")
	pass # Replace with function body.

func _on_hard_pressed() -> void:
	option_controller.set_difficulty("Hard")
	pass # Replace with function body.
	
# child node
# detach itself from parent

#func _on_close_menu_requested() -> void:
	#if get_parent():
		## Asks the parent node to detach this child from the visual screen
		#get_parent().remove_child(self)
# Inside the child scene's script (e.g., CloseButton.gd or Bullet.gd)

# kill itself
#func _on_pressed() -> void:
	## "Hey Godot, please delete me safely at the end of this frame."
	#queue_free()
