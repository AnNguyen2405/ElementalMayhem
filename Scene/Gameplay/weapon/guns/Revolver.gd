extends Weapon
class_name Revolver

func _ready():
	#weapon_name = "Revolver"
	#fire_rate = 1.7
	#damage = 50
	#sprite_path = "C:/Users/ngocb/OneDrive/Documents/weapon/Revolver - Colt 45 [64x32].png"
	#apply_weapon_profile()
	if WeaponStorage.weapon_array.is_empty():
		await WeaponStorage.weapon_ready
	
	weapon_dict = WeaponStorage.weapon_array[1]
	
	weapon_name = weapon_dict["name"] # Force exact match string
	fire_rate = weapon_dict["fire_rate"]     # High-speed firing rate delay
	damage = weapon_dict["damage"]
	sprite_path = weapon_dict["url"]
	
	var weapon_texture = await ImageManager.download_weapon_icon(sprite_path)
	apply_weapon_profile(weapon_texture)
