#extends Node2D
#class_name Weapon
#
#@export var projectile_scene: PackedScene
#var is_configured: bool = false
#
## Properties that subclasses will read/write
##added, this retrieve a Dictionary from WeaponStorage
#var weapon_dict: Dictionary 
#
#var weapon_name: String = ""
#var damage: int = 10
#var damage_multiplier: float = 1.0
#
#var fire_rate: float = 0.2
#var sprite_path: String = "" 
#var fire_timer: float = 0.0
#
#func get_current_damage_modifier() -> float:
	## If a power-up profile exists, use its damage modifier. Otherwise, default to 1.0
	#if Global.active_bullet_profile:
		#return Global.active_bullet_profile.damage_modifier
	#return 1.0
#
#func _process(delta):
	#var mouse_pos = get_global_mouse_position()
	#look_at(get_global_mouse_position())
	#if mouse_pos.x < global_position.x:
		#scale.y = -1
	#else:
		#scale.y = 1
		#
	#if is_configured:
		#if fire_timer > 0:
			#fire_timer -= delta
#
		#if fire_timer <= 0:
			#fire()
			#fire_timer = fire_rate 
#
#func _unhandled_input(event):
	#if Input.is_key_pressed(KEY_1):
		#Global.active_bullet_profile = null
		#print("Debug: Reset ammo back to default baseline!")
		#
	#if Input.is_key_pressed(KEY_2):
		#Global.active_bullet_profile = load("res://Scene/Gameplay/weapon/bullet/piercing_bullet.tres")
		#print("Debug: Loaded Animated Piercing Bullets!")
		#
	#if Input.is_key_pressed(KEY_3):
		#Global.active_bullet_profile = load("res://Scene/Gameplay/weapon/bullet/bouncing_bullet.tres")
		#print("Debug: Loaded Bouncing Bullets!")
		#
	## --- ADD THIS HOTKEY FOR SPLITTING SHOTGUNS ---
	#if Input.is_key_pressed(KEY_4):
		#var split_profile = load("res://Scene/Gameplay/weapon/bullet/split_bullet.tres")
		#if split_profile:
			#Global.active_bullet_profile = split_profile
			#print("Debug: Loaded Cluster Split Bullets!")
		#else:
			#print("Debug ERROR: Could not find res://split_bullet.tres - Check path!")
	#if Input.is_key_pressed(KEY_5):
		#var heavy_profile = load("res://Scene/Gameplay/weapon/bullet/powerful_bullet.tres")
		#if heavy_profile:
			#Global.active_bullet_profile = heavy_profile
			#print("Debug: Loaded High-Impact Powerful Bullets!")
		#else:
			#print("Debug ERROR: Could not find res://powerful_bullet.tres - Check path!")
	## Inside weapon.gd -> _unhandled_input(event)
	#if Input.is_key_pressed(KEY_6):
		#var break_profile = load("res://Scene/Gameplay/weapon/bullet/armor_breaker.tres")
		#if break_profile:
			#Global.active_bullet_profile = break_profile
			#print("Debug: Loaded Armor Breaker Rounds!")
		#else:
			#print("Debug ERROR: Could not find res://armor_breaker.tres - Check path!")
		#
## Dedicated function to update visuals safely
## modified - apply texture fetched from azure blob storage
#func apply_weapon_profile(texture: Texture):
	#var sprite_node = find_child("WeaponSprite") as Sprite2D
	#if sprite_node and sprite_path != "":
		#sprite_node.texture = texture
	#fire_timer = fire_rate
	#is_configured = true
#
#func fire():
	#pass

extends Node2D
class_name Weapon

# Define these here so Glock, Rifle, and Revolver can use them!
var weapon_dict: Dictionary
var weapon_name: String = ""
var fire_rate: float = 1.0
var damage: float = 10.0
var sprite_path: String = ""

@export var bullet_scene: PackedScene = preload("res://Scene/Gameplay/weapon/projectile.tscn")

# Add a placeholder function if your guns call apply_weapon_profile()
func apply_weapon_profile(texture: Texture):
	# If you have a Sprite2D node on the gun, update its texture here
	var sprite = find_child("WeaponSprite")
	#if sprite and "texture" in sprite and sprite_path != "":
	sprite.texture = texture

func get_current_damage_modifier() -> float:
	# Default fallback to 1.0 so it doesn't change your base math results
	return 1.0

func _physics_process(_delta: float) -> void:
	look_at_mouse()
	
func look_at_mouse():
	# Rotates the entire player structure to face the mouse cursor globally.
	var mouse_pos = get_global_mouse_position()
	look_at(mouse_pos)
	if mouse_pos.x < global_position.x:
		scale.y = -1
	else:
		scale.y = 1

func fire():
	if not bullet_scene:
		return

	# 1. Fetch dynamic setup parameters from your central manager
	var final_speed = LoadoutManager.active_bullet_profile.speed_modifier
	var final_color = LoadoutManager.get_bullet_render_color()
	var max_bounce = LoadoutManager.active_bullet_profile.max_bounce
	var should_split = LoadoutManager.active_bullet_profile.should_split
	var manager_damage_mult = LoadoutManager.active_bullet_profile.damage_modifier

	# 2. Find muzzle position placement
	var muzzle = find_child("Muzzle")
	var spawn_pos = muzzle.global_position if muzzle else global_position

	# 3. Instantiate the Projectile
	var bullet = bullet_scene.instantiate() as Projectile
	if bullet:
		# --- 1. SET COMBO AND ELEMENT FIRST ---
		# Hand these over immediately so they are available for initialization functions
		if LoadoutManager.active_power_source and "element" in LoadoutManager.active_power_source:
			bullet.bullet_element = LoadoutManager.active_power_source.element
		else:
			bullet.bullet_element = 0 # Neutral
			
		bullet.active_combo = LoadoutManager.active_combo
		
		# --- 2. RUN PRODUCING ARCHITECTURE ---
		# Pass down physical data rules to set up profile metrics
		if bullet.has_method("setup_projectile"):
			bullet.setup_projectile(final_speed, final_color, max_bounce, should_split)
			
		bullet.global_position = spawn_pos
		bullet.rotation = global_rotation
		
		# Combine gun damage with bullet profile damage multipliers
		bullet.current_damage = damage * manager_damage_mult * get_current_damage_modifier()
		
		# --- 3. ADD TO ACTIVE TREE LAST ---
		# Now that everything is fully baked in RAM, push to active tree safely
		get_tree().root.add_child(bullet)
