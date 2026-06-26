extends Control

var button_type = null
var option_scene_blueprint: PackedScene = load("res://Scene/Options/option.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$fade_transition.show()
	$fade_transition/AnimationPlayer.play("fade_out")
	Global.last_scene = get_tree().current_scene.scene_file_path
	ScoreManager.high_score_available.connect(_on_high_score_available)
	$ScoreContainer/ScoreGlobal.text = str(ScoreManager.global_high_score)
	$ScoreContainer/ScoreLocal.text = str(ScoreManager.high_score)
	pass # Replace with function body.
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _on_continue_pressed() -> void:
	print(Global.last_scene)
	print(Global.num)
	pass # Replace with function body.
	
func _on_new_game_pressed() -> void:
	button_type = "start"
	$fade_transition.show()
	$fade_transition/fade_timer.start()
	$fade_transition/AnimationPlayer.play("fade_in")
	#get_tree().change_scene_to_file("res://SkillSelection/skill_selection.tscn")

func _on_options_pressed() -> void:
	var option = option_scene_blueprint.instantiate()
	add_child(option)
	pass # Replace with function body.

func _on_quit_pressed() -> void:
	get_tree().quit()
	pass # Replace with function body.

func _on_fade_timer_timeout() -> void:
	if button_type == "start":
		get_tree().change_scene_to_file("res://Scene/Loading/loading.tscn")
		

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
	
func _on_high_score_available() -> void:
	$ScoreContainer/ScoreGlobal.text = str(ScoreManager.global_high_score)
	$ScoreContainer/ScoreLocal.text = str(ScoreManager.high_score)
