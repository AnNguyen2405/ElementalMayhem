extends Control

@onready var progress_bar = $ProgressBar
@export var next_scene_path: String = "res://Scene/SkillSelection/skill_selection.tscn"
var progress : Array[float] = []
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ResourceLoader.load_threaded_request(next_scene_path)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var status = ResourceLoader.load_threaded_get_status(next_scene_path, progress)
	match status:
		ResourceLoader.THREAD_LOAD_IN_PROGRESS:
			#if not progress.is_empty():
				#var pct = progress[0] * 100
				#progress_bar.value = pct
			#else:
				## Optional: Handle the frame where progress isn't populated yet
				#progress_bar.value = 0
			var pct = progress[0] * 100
			progress_bar.value = pct
		ResourceLoader.THREAD_LOAD_LOADED:
			var pct = progress[0] * 100
			progress_bar.value = pct
			set_process(false) 
			# 2. Artificially pause execution right here for 1 second to let the player process the UI
			await get_tree().create_timer(0.5).timeout 
			
			# 3. Perform transition cleanly
			var scene = ResourceLoader.load_threaded_get(next_scene_path)
			print(scene)
			if scene is PackedScene:
				get_tree().change_scene_to_packed(scene)
