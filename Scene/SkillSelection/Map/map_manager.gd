extends Node2D

const CHUNK_SIZE_PIXELS = 1024
const LOAD_RADIUS = 1

var active_chunks = {}
var player: CharacterBody2D

func _ready() -> void:
	player = get_tree().get_first_node_in_group("player") as CharacterBody2D

func _process(_delta: float) -> void:
	if not player:
		player = get_tree().get_first_node_in_group("player") as CharacterBody2D
		if not player:
			return
	
	var player_chunk_pos = Vector2i(
		floori(player.global_position.x / CHUNK_SIZE_PIXELS),
		floori(player.global_position.y / CHUNK_SIZE_PIXELS)
	)
	
	update_chunks(player_chunk_pos)

func update_chunks(player_chunk_pos: Vector2i) -> void:
	var visible_chunks = []
	for x in range(-LOAD_RADIUS, LOAD_RADIUS + 1):
		for y in range(-LOAD_RADIUS, LOAD_RADIUS + 1):
			visible_chunks.append(player_chunk_pos + Vector2i(x, y))
			
	for chunk_pos in visible_chunks:
		if not active_chunks.has(chunk_pos):
			var chunk = ChunkFactory.create_chunk()
			chunk.global_position = Vector2(chunk_pos * CHUNK_SIZE_PIXELS)
			add_child(chunk)
			chunk.initialize(chunk_pos)
			active_chunks[chunk_pos] = chunk
			
	var chunks_to_remove = []
	for chunk_pos in active_chunks.keys():
		if not chunk_pos in visible_chunks:
			chunks_to_remove.append(chunk_pos)
			
	for chunk_pos in chunks_to_remove:
		var chunk = active_chunks[chunk_pos]
		chunk.queue_free()
		active_chunks.erase(chunk_pos)
