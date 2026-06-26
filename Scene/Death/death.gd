extends ColorRect

var path_option = ""
func _ready() -> void:
	get_tree().paused = true
	$death_animation.play("death_fade_in")
	await $death_animation.animation_finished
	$CenterBox/VBoxContainer/Label/death_label_animation.play("label_fade_in")
	await $CenterBox/VBoxContainer/Label/death_label_animation.animation_finished
	$CenterBox/VBoxContainer/VBoxContainer2/death_option_animation.play("option_fade_in")
	await $CenterBox/VBoxContainer/VBoxContainer2/death_option_animation.animation_finished
	
# Called every frame. 'delta' is the elapsed time since the previous frame.

func _on_try_again_pressed() -> void:
	path_option = "res://Scene/SkillSelection/skill_selection.tscn"
	$fade_transition.show()
	$fade_transition/fade_timer.start()
	$fade_transition/AnimationPlayer.play("fade_in")
	pass # Replace with function body.

func _on_quit_pressed() -> void:
	path_option = "res://Scene/MainMenu/mainmenu.tscn"
	$fade_transition.show()
	$fade_transition/fade_timer.start()
	$fade_transition/AnimationPlayer.play("fade_in")
	pass # Replace with function body.
	
func _on_fade_timer_timeout() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file(path_option)
