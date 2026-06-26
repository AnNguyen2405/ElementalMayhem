extends CharacterBody2D
class_name CharacterBase 

const BASE_SPEED = 500.0
var speed = 200.0
const KNOCKBACK_FORCE = 150.0 
const MAX_HEALTH = 50

var is_alive: bool = true
var is_attacking: bool = false
var enemies_already_hit: Array = []

#skill variables
var damage_output_factor: float = 1.0
var damage_reduction_factor: float = 1.0 
var max_ap: float = 100.0
var current_ap: float = 0.0

var shoot_cooldown_timer: float = 0.0
var active_weapon: Weapon = null
@onready var weapon_slot: Marker2D = $WeaponSlot

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var attack_area: Area2D = $AttackArea
@onready var attack_shape: CollisionShape2D = $AttackArea/CollisionShape2D

var last_direction: Vector2 = Vector2.RIGHT

func _ready() -> void:
	add_to_group("player")
	attack_shape.disabled = true
	add_to_group("Player")
	if has_node("/root/LoadoutManager"):
		LoadoutManager.call_deferred("instantiate_weapon_in_world")
	print("Player initialized")
	CharacterManager.current_player = self
	CharacterManager.player_initialized.emit()
	GameplayManager.max_health = MAX_HEALTH
	GameplayManager.current_health = MAX_HEALTH
	GameplayManager.player_initialized.emit()
	
func assign_skill(skill: Node):
	print("Skill added: ", CharacterManager.selected_skill)
	self.add_child(skill)

func _physics_process(_delta: float) -> void:
	if not is_alive: return


	# Gọi hàm xử lý nút bấm của skill (con sẽ tự viết đè)
	handle_skill_input()
	# Handle standard 8-way movement vectors
	process_movement()
	
	# Make the player character (or weapon layout) face toward the crosshair pointer
	
	# --- FIX: Passed delta parameter down into the tracking logic ---
	handle_shooting(_delta)
	
	#if Input.is_action_just_pressed("attack"):
		#attack()
		
	process_animation()
	move_and_slide()

func process_movement() -> void:
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if direction != Vector2.ZERO:
		velocity = direction * speed
		last_direction = direction
	else:
		velocity = Vector2.ZERO
	update_hitbox_direction()

func update_hitbox_direction() -> void:
	if last_direction.x < 0:
		attack_area.scale.x = -1
	elif last_direction.x > 0:
		attack_area.scale.x = 1

func attack() -> void:
	is_attacking = true
	attack_shape.disabled = false
	enemies_already_hit.clear()
	animated_sprite_2d.play("attack_right")
	animated_sprite_2d.frame = 0 

func take_damage(damage: int, attacker_position: Vector2) -> void:
	if not is_alive: return
	
	# Áp dụng giảm sát thương tại đây
	var final_damage = int(damage * damage_reduction_factor)
	GameplayManager.current_health -= final_damage
	print(name, " nhận sát thương thực tế: ", final_damage)
	print("Máu còn lại của Hero: ", GameplayManager.current_health)
	GameplayManager.damage_taken.emit()
	
	if GameplayManager.current_health <= 0:
		GameplayManager.lethal_damage_taken.emit()
		_die()
	else:
		var knockback_direction = (position - attacker_position).normalized()
		var target_knockback_position = position + (knockback_direction * KNOCKBACK_FORCE)
		var tween = create_tween()
		tween.set_ease(Tween.EASE_OUT)
		tween.set_trans(Tween.TRANS_CUBIC)
		tween.tween_property(self, "position", target_knockback_position, 0.3)

func _die() -> void:
	is_alive = false
	velocity = Vector2.ZERO
	animated_sprite_2d.play("death_right")
	
func process_animation() -> void:
	if not is_alive: return
	if is_attacking: return 
	if velocity != Vector2.ZERO:
		play_animation("run", last_direction)
	else:
		play_animation("idle", last_direction)

func play_animation(prefix: String, dir: Vector2) -> void:
	if dir.x != 0:
		animated_sprite_2d.flip_h = dir.x < 0
	animated_sprite_2d.play(prefix + "_right")

func gain_ap(amount: float) -> void:
	current_ap = min(current_ap + amount, max_ap)

# Hàm trống để con viết đè
func handle_skill_input() -> void:
	pass

# Hàm hiện chữ dùng chung cho cả bố lẫn con
func show_message(text_content: String, text_color: Color = Color.WHITE) -> void:
	var label = Label.new()
	var custom_font = load("res://webfontkit-BoldPixels/boldpixels.ttf")
	label.add_theme_font_override("font", custom_font)
	label.text = text_content
	label.add_theme_color_override("font_color", text_color)
	label.add_theme_font_size_override("font_size", 50) 
	label.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST  
	
	label.scale = Vector2(0.5, 0.5)
	label.autowrap_mode = TextServer.AUTOWRAP_OFF 
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER 
	
	add_child(label)
	await get_tree().process_frame 
	
	var label_size = label.get_combined_minimum_size()
	var target_x = -(label_size.x * label.scale.x) / 2
	var target_y = -label_size.y - 35   
	
	label.position = Vector2(target_x, target_y)
	
	var tween = create_tween()
	tween.tween_property(label, "position:y", label.position.y - 8, 1.5).set_trans(Tween.TRANS_LINEAR)
	tween.finished.connect(func(): label.queue_free()) 

# --- SIGNALS ---
func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite_2d.animation == "attack_right":
		is_attacking = false
		attack_shape.disabled = true
		enemies_already_hit.clear()

func _on_attack_area_body_entered(body: Node2D) -> void:
	if body.has_method("take_damage") and body != self:
		if not enemies_already_hit.has(body):
			enemies_already_hit.append(body) 
			var current_damage = int(500 * damage_output_factor)
			body.take_damage(current_damage, global_position)

# --- AUTO-SHOOT TRACKING METRICS ---


#func handle_movement():
	## Pull movement axis strengths based on project input mappings
	#var input_direction: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	#
	## Apply velocity values and run engine slide vector calculations safely
	#velocity = input_direction * movement_speed
	#move_and_slide()

func look_at_mouse():
	# Rotates the entire player structure to face the mouse cursor globally.
	look_at(get_global_mouse_position())

func handle_shooting(delta: float):
	# 1. Constantly tick down the shooting cooldown timer every frame
	if shoot_cooldown_timer > 0.0:
		shoot_cooldown_timer -= delta

	# 2. Safely grab the weapon sitting inside your WeaponSlot node hierarchy
	if weapon_slot and weapon_slot.get_child_count() > 0:
		active_weapon = weapon_slot.get_child(0) as Weapon
	else:
		active_weapon = null

	# 3. If no weapon is equipped or the cooldown timer hasn't hit zero, wait
	if not active_weapon or shoot_cooldown_timer > 0.0:
		return

	# 4. INPUT-FREE AUTO FIRE TRIGGER
	# Fires immediately on frame readiness, resetting the weapon's custom fire rate delay!
	active_weapon.fire()
	shoot_cooldown_timer = active_weapon.fire_rate

func _unhandled_input(event: InputEvent):
	if not (event is InputEventKey and event.pressed): 
		return
		
	var changed: bool = false
	
	match event.keycode:
		KEY_1:
			LoadoutManager.swap_loadout("Glock")
			changed = true
		KEY_2:
			LoadoutManager.swap_loadout("SubmachineGun")
			changed = true
		KEY_3:
			LoadoutManager.swap_loadout("Rifle")
			changed = true
		KEY_4:
			LoadoutManager.swap_loadout("Shotgun")
			changed = true
		KEY_5:
			LoadoutManager.swap_loadout("Sniper")
			changed = true
		KEY_F1:
			LoadoutManager.swap_loadout("Revolver")
			changed = true
		KEY_6:
			var path = "res://Scene/Gameplay/weapon/bullet/piercing_bullet.tres"
			if FileAccess.file_exists(path):
				LoadoutManager.swap_loadout("", load(path) as BulletData)
				changed = true
		KEY_7:
			var path = "res://Scene/Gameplay/weapon/bullet/bouncing_bullet.tres"
			if FileAccess.file_exists(path):
				LoadoutManager.swap_loadout("", load(path) as BulletData)
				changed = true
		KEY_8:
			var path = "res://Scene/Gameplay/weapon/bullet/armor_breaker.tres"
			if FileAccess.file_exists(path):
				LoadoutManager.swap_loadout("", load(path) as BulletData)
				changed = true
		KEY_9:
			var path = "res://Scene/Gameplay/weapon/bullet/split_bullet.tres"
			if FileAccess.file_exists(path):
				LoadoutManager.swap_loadout("", load(path) as BulletData)
				changed = true
		KEY_0:
			var path = "res://Scene/Gameplay/weapon/bullet/powerful_bullet.tres"
			if FileAccess.file_exists(path):
				LoadoutManager.swap_loadout("", load(path) as BulletData)
				changed = true
		KEY_Q:
			var path = "res://Scene/Gameplay/weapon/power source/flame_source.tres"
			if FileAccess.file_exists(path):
				LoadoutManager.swap_loadout("", null, load(path))
				changed = true
		KEY_W:
			var path = "res://Scene/Gameplay/weapon/power source/ice_source.tres"
			if FileAccess.file_exists(path):
				LoadoutManager.swap_loadout("", null, load(path))
				changed = true
		KEY_E:
			var path = "res://Scene/Gameplay/weapon/power source/electric_source.tres"
			if FileAccess.file_exists(path):
				LoadoutManager.swap_loadout("", null, load(path))
				changed = true
		KEY_R:
			var path = "res://Scene/Gameplay/weapon/power source/water_source.tres"
			if FileAccess.file_exists(path):
				LoadoutManager.swap_loadout("", null, load(path))
				changed = true
		KEY_T:
			var path = "res://Scene/Gameplay/weapon/power source/rock_source.tres"
			if FileAccess.file_exists(path):
				LoadoutManager.swap_loadout("", null, load(path))
				changed = true
			
		KEY_BACKSPACE:
			LoadoutManager.swap_loadout("Glock", BulletData.new(), null)
			changed = true

	if changed:
		print_current_loadout()

# =========================================================
# 📊 LOADOUT CONSOLE PRINTER (Cleaned & Left-Aligned)
# =========================================================
func print_current_loadout():
	var w_name = LoadoutManager.active_weapon_type
	var b_name = LoadoutManager.get_active_bullet_name() # <-- FIXED: Pulls accurate path-parsed names!
		
	var p_name = "None"
	if LoadoutManager.active_power_source and "element" in LoadoutManager.active_power_source:
		match LoadoutManager.active_power_source.element:
			1: p_name = "Flame"
			2: p_name = "Ice"
			3: p_name = "Electric"
			4: p_name = "Water"
			5: p_name = "Rock"

	print("Weapon: ", w_name, " | Bullet: ", b_name, " | Power: ", p_name)

func pick_up() -> void:
	print("Item picked up")
	show_message("Item picked up!")
