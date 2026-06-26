extends Node2D

# point
signal has_new_point
var point = 0

# hp
signal player_initialized
signal damage_taken
signal lethal_damage_taken
var max_health = 300
var current_health = 300

# This could get all data of the game and send a save signal to the database 
func _ready() -> void:
	#player_initialized.connect(_on_player_init)
	damage_taken.connect(_handle_negative_health)
	ScoreManager.score_updated.connect(_update_new_point)
	pass

func _handle_negative_health() -> void:
	if current_health < 0:
		current_health = 0

func _update_new_point() -> void:
	point = ScoreManager.current_score
	has_new_point.emit()
