extends Node

signal data_populated
var loot_api_caller: Node
var loot_array: Array
@onready var loot_api_caller_blueprint: PackedScene = preload("res://Scene/Global/LootManager/LootAPICaller.tscn")

func _ready() -> void:
		loot_api_caller = loot_api_caller_blueprint.instantiate()
		loot_api_caller.data_populated.connect(_on_data_populated)
		add_child(loot_api_caller)

func _on_data_populated() -> void:
	print("Logic called from LootManager")
#
func get_random_type():
	var index = randi() % loot_array.size()
	return loot_array[index]
