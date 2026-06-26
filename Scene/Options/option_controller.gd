extends Node

func set_difficulty(difficulty: String) -> void:
	Global.difficulty = difficulty
	print(Global.difficulty)

func is_from_pause() -> bool:
	return  Global.last_scene == "res://Scene/Gameplay/CompleteGameplay.tscn"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(Global.last_scene)
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
