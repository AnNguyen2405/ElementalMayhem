extends Control

# set mode in Inspector/Process to When Pause
var option_scene_blueprint: PackedScene = load("res://Scene/Options/option.tscn")

func _ready():
	Global.last_scene = get_tree().current_scene.scene_file_path
	#print(self.name)

func _on_resume_pressed() -> void:
	#get_tree().change_scene_to_file("res://Scene/Gameplay/CompleteGameplay.tscn")
	get_tree().paused = false
	queue_free()

func _on_options_pressed() -> void:
	#get_tree().change_scene_to_file("res://Scene/Options/option.tscn")
	var option = option_scene_blueprint.instantiate()
	add_child(option)

func _on_save_and_quit_pressed() -> void:
	$fade_transition.show()
	$fade_transition/fade_timer.start()
	$fade_transition/AnimationPlayer.play("fade_in")
	# need to add save logic here
	
func _on_fade_timer_timeout() -> void:
	#print("Logic reached here!")
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scene/MainMenu/mainmenu.tscn")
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
