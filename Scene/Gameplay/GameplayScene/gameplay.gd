extends ColorRect

var dead_scene_blueprint: PackedScene = load("res://Scene/Death/death.tscn")
var pause_scene_blueprint: PackedScene = load("res://Scene/Pause/pause.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameplayManager.has_new_point.connect(_on_point_gain)
	GameplayManager.player_initialized.connect(_on_player_initialized)
	GameplayManager.damage_taken.connect(_on_take_damage)
	GameplayManager.lethal_damage_taken.connect(_on_lethal_damage_taken)
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_pause_pressed() -> void:
	get_tree().paused = true
	var pause = pause_scene_blueprint.instantiate()
	add_child(pause)

func _on_kill_pressed() -> void:
	var death = dead_scene_blueprint.instantiate()
	add_child(death)
	pass # Replace with function body.
	
func _on_point_gain() -> void:
	$Point.text = str(GameplayManager.point)
	
func _on_player_initialized() -> void:
	$HPBar.max_value = GameplayManager.max_health
	$HPBar.value = GameplayManager.current_health
	$HpValue.text = str(GameplayManager.current_health)
	
func _on_take_damage() -> void:
	$HPBar.value = GameplayManager.current_health
	$HpValue.text = str(GameplayManager.current_health)
	
func _on_lethal_damage_taken() -> void:
	$HPBar.value = GameplayManager.current_health
	$HpValue.text = str(GameplayManager.current_health)
	var death = dead_scene_blueprint.instantiate()
	add_child(death)
