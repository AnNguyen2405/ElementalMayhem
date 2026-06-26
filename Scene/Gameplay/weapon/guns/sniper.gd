extends Weapon
class_name Sniper

@export var has_aimbot: bool = true

func _ready():
	#weapon_name = "Sniper"
	#fire_rate = 1.5
	#damage = 30
	#sprite_path = "res://Sprite/[SNIPER_SHOOTING]_Sniper_rifle_[KAR98]_V1.00.png"
	#apply_weapon_profile()
	if WeaponStorage.weapon_array.is_empty():
		await WeaponStorage.weapon_ready
	
	weapon_dict = WeaponStorage.weapon_array[4]
	
	weapon_name = weapon_dict["name"] # Force exact match string
	fire_rate = weapon_dict["fire_rate"]     # High-speed firing rate delay
	damage = weapon_dict["damage"]
	sprite_path = weapon_dict["url"]
	
	
	var weapon_texture = await ImageManager.download_weapon_icon(sprite_path)
	apply_weapon_profile(weapon_texture)
