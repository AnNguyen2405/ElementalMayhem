extends Node

const BASE_CHUNK_SCENE = preload("res://base_chunk.tscn")

func create_chunk() -> Node2D:
	return BASE_CHUNK_SCENE.instantiate()
