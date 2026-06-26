extends Node
# holds weapon data and image fetch from the url
signal weapon_ready
var weapon_api_caller: Node
var weapon_array = []
@onready var weapon_api_caller_blueprint: PackedScene = preload("res://Scene/Global/WeaponStorage/WeaponAPICaller.tscn")

func _ready() -> void:
		weapon_api_caller = weapon_api_caller_blueprint.instantiate()
		weapon_api_caller.data_populated.connect(_on_data_populated)
		add_child(weapon_api_caller)

func _on_data_populated() -> void:
	print("Logic called from WeaponManager")
	weapon_ready.emit()
	pass
