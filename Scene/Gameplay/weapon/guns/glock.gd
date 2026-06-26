extends Weapon
class_name Glock

func _ready():
	#weapon_name = "Glock"
	#fire_rate = 1      
	#damage = 10          
	#sprite_path = "res://Sprite/Glock - P80 [64x48].png" 
	#apply_weapon_profile()
	
	if WeaponStorage.weapon_array.is_empty():
		await WeaponStorage.weapon_ready
	
	weapon_dict = WeaponStorage.weapon_array[0]
	
	weapon_name = weapon_dict["name"] # Force exact match string
	fire_rate = weapon_dict["fire_rate"]     # High-speed firing rate delay
	damage = weapon_dict["damage"]
	sprite_path = weapon_dict["url"]
	
	var weapon_texture = await ImageManager.download_weapon_icon(sprite_path)
	apply_weapon_profile(weapon_texture)
	
