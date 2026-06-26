extends Node2D

#func _ready() -> void:
	## Wait one frame processing cycle to catch post-spawn scaling overrides
	#var spawner1 = load("res://Scene/Gameplay/entity/Scene/Enemies/mushroom_spawn_manager.tscn")
	#var spawner2 = load("res://Scene/Gameplay/entity/Scene/Enemies/swampling_spawn_manager.tscn")
	#var spawner3 = load("res://Scene/Gameplay/entity/Scene/Enemies/toxicshroom_spawn_manager.tscn")
	#var spawner1_instance = spawner1.instantiate()
	#var spawner2_instance = spawner2.instantiate()
	#var spawner3_instance = spawner3.instantiate()
	#print("Spawner created")
	#add_child(spawner1_instance)
	#add_child(spawner2_instance)
	#add_child(spawner3_instance)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _exit_tree() -> void:
	print("Gameplay exitted!")
	CharacterManager.current_player = self
	ScoreManager.game_concluded.emit()
