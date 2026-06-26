extends Node

var noise: FastNoiseLite

func _ready() -> void:
	noise = FastNoiseLite.new()
	noise.seed = randi()
	noise.frequency = 0.05

func get_tile_type(global_tile_pos: Vector2i) -> Vector2i:
	var val = noise.get_noise_2d(global_tile_pos.x, global_tile_pos.y)
	if val < -0.2:
		return Vector2i(0, 5)
	elif val <= 0.1:
		return Vector2i(1, 2)
	else:
		return Vector2i(4, 2)
