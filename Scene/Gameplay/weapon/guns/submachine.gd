extends Weapon
class_name SubmachineGun

func _ready():
	# get corresponding dict from the weapon_array
	if WeaponStorage.weapon_array.is_empty():
		await WeaponStorage.weapon_ready
	
	weapon_dict = WeaponStorage.weapon_array[5]
	weapon_name = weapon_dict["name"] # Force exact match string
	fire_rate = weapon_dict["fire_rate"]     # High-speed firing rate delay
	damage = weapon_dict["damage"]
	sprite_path = weapon_dict["url"]
	
	var weapon_texture = await ImageManager.download_weapon_icon(sprite_path)
	apply_weapon_profile(weapon_texture)
