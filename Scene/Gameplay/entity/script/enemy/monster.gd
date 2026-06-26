extends CharacterBody2D
class_name BaseMonster

const BASE_SPEED = 100
const STOP_DISTANCE: float = 50.0
const KNOCKBACK_FORCE: int = 40
const MAX_HEALTH = 20

var health: int = 20
var target = null
var is_alive = true
var is_attacking = false          
var hero_in_attack_range = false  
var speed = 100

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var health_bar: Node2D = $HealthBar
@onready var attack_area: Area2D = $AttackArea
@onready var attack_area_collision_shape_2d: CollisionShape2D = $AttackArea/CollisionShape2D

# weapon interaction variable
var armor_break_multiplier: float = 1.0
var uzi_ice_freeze_hits: int = 0

var is_burning: bool = false
var is_stunned: bool = false
var burn_tick_damage: float = 0.0
var status_timer: float = 0.0
var tick_timer: float = 0.0

func _ready() -> void:
	health_bar.init_health(health)

func _on_attack_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		hero_in_attack_range = true

func _on_attack_area_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		hero_in_attack_range = false

func _on_detection_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"): 
		target = body

func _on_detection_area_body_exited(body: Node2D) -> void:
	if body.is_in_group("player") and is_alive:
		target = null

func take_damage(damage: int, attacker_position: Vector2) -> void:
	if not is_alive: return
	health -= damage
	if health_bar: health_bar.update_health(health)
	if health <= 0: _die()
	else:
		var knockback_direction = (position - attacker_position).normalized()
		var target_knockback_position = position + (knockback_direction * KNOCKBACK_FORCE)
		var tween = create_tween()
		tween.tween_property(self, "position", target_knockback_position, 0.3)

func _die() -> void:
	is_alive = false
	animated_sprite_2d.play("die")
	set_collision_layer_value(3, false) 
	$CollisionShape2D.set_deferred("disabled", true)
	reward_ap_to_player()
	count_kill()
	ScoreManager.add_score(10)

func reward_ap_to_player() -> void:
	# Tìm nhân vật chính trong nhóm "player"
	var players = get_tree().get_nodes_in_group("player")
	if players.size() > 0:
		var player = players[0]
		
		# Cộng AP cho player
		if player.has_method("gain_ap"):
			var ap_reward = 15.0
			player.gain_ap(ap_reward)
			
			# Hiện chữ thông báo chuẩn pixel trên đầu player
			if player.has_method("show_message"):
				player.show_message("+ " + str(int(ap_reward)) + " AP", Color.CYAN)
				
# weapon interaction

func clear_statuses():
	is_burning = false
	is_stunned = false
	speed = BASE_SPEED
	modulate = Color(1, 1, 1) # Reset to normal sprite color

# Helper method to apply ice freeze states cleanly
func freeze_target(duration: float):
	speed = 0.0
	status_timer = duration
	modulate = Color(0.1, 0.9, 2.5) # Neon Frozen solid lock tint

# Shotgun Chain Stun propagation script logic
func chain_shock_nearby_targets():
	var detection_radius: float = 200.0 # Clear area of effect range in pixels
	
	# Create a temporary physics query shape
	var query = PhysicsShapeQueryParameters2D.new()
	var circle = CircleShape2D.new()
	circle.radius = detection_radius
	
	query.shape = circle
	
	# --- FIX: Uses safe transform vector matrix targeting directly ---
	query.transform = Transform2D(0, global_position)
	query.collision_mask = collision_mask # Look on the same layer monsters live on
	
	# Query the 2D physics world space state
	var space_state = get_world_2d().direct_space_state
	var results = space_state.intersect_shape(query)
	
	for result in results:
		var target = result.collider as CollisionObject2D
		
		# Ensure we don't infinitely trigger loops back onto ourselves!
		if target and target != self and target is Monster:
			if target.has_method("apply_elemental_status"):
				# Pass element 3 (Electric) with a generic combo signature to lock them down
				target.apply_elemental_status(3, 0.0, ComboManager.ComboID.NONE, null)
				print("Chain Stun arched over and locked down: ", target.name)
func apply_elemental_status(element_type: int, incoming_damage: float, active_combo: int, current_bullet: Projectile):
	# -------------------------------------------------------------
	# SPECIAL PRE-CHECK: UZI + ARMOR BREAKER + ELECTRIC OVERRIDE
	# -------------------------------------------------------------
	var modified_damage = incoming_damage
	if is_stunned and active_combo == ComboManager.ComboID.UZI_SHRED_ELEC:
		# Amplifies structural calculations by 1.5x if target is locked down!
		modified_damage *= 1.5
		health -= (modified_damage - incoming_damage) # Deduct extra structural disparity margin
		print(name, " Uzi Shock Synergized! Amplified Hit Value: ", modified_damage)

	match element_type:
		1: # --- FLAME STATUS ---
			is_burning = true
			burn_tick_damage = modified_damage * 0.1
			
			# REVOLVER + ARMOR BREAKER + FLAME COMBO
			if active_combo == ComboManager.ComboID.REV_MELT:
				burn_tick_damage = modified_damage * 0.5 # Boost tick damage to 0.5x total damage
				
			status_timer = 3.0 # Lasts for 3 seconds (6 ticks total)
			tick_timer = 0.0
			modulate = Color(2.0, 0.5, 0.2) # Glow red-orange
			
		2: # --- ICE STATUS ---
			# --- FIX: Resolved 'current_bullet.Global' crash and added null safety guards ---
			if active_combo == ComboManager.ComboID.RIFLE_BOUNCE_FREEZE:
				if current_bullet and current_bullet.current_bounce_left < Global.active_bullet_profile.max_bounce:
					freeze_target(3.0)
					return
			
			elif active_combo == ComboManager.ComboID.REV_PERMA_FREEZE:
				freeze_target(3.0)
				return
				
			# UZI + SPLIT + ICE COMBO: Stack accumulation
			elif active_combo == ComboManager.ComboID.UZI_FREEZE_STACK:
				uzi_ice_freeze_hits += 1
				if uzi_ice_freeze_hits >= 5:
					uzi_ice_freeze_hits = 0
					freeze_target(1.0) # Flash freeze for 1 second flat
				return

			# Default Ice behavior
			speed = BASE_SPEED * 0.5 # Slows movement speed by 50%
			status_timer = 3.0
			modulate = Color(0.5, 0.8, 2.0) # Frosty blue
			
		3: # --- ELECTRIC STATUS ---
			is_stunned = true
			speed = 0.0 # Stop enemy completely
			status_timer = 0.5 
			modulate = Color(2.0, 2.0, 0.3) # Bright yellow
			
			# SHOTGUN + SPLIT + ELECTRIC COMBO
			if active_combo == ComboManager.ComboID.SG_CHAIN_STUN:
				chain_shock_nearby_targets()
				
			# RIFLE + ARMOR BREAKER + ELECTRIC COMBO
			elif active_combo == ComboManager.ComboID.RIFLE_HP_SHRED:
				#var shred_percent = 0.10 # Normal
				#if monster_type == "elite": shred_percent = 0.03
				#elif monster_type == "boss": shred_percent = 0.01
				var shred_percent = 0.05
				
				var shred_damage = MAX_HEALTH * shred_percent
				health -= shred_damage
				print(name, " Max HP Shred Active! Lost: ", shred_damage)
			
		4: # --- WATER STATUS ---
			var base_heal = modified_damage * 0.5
			var player = get_tree().get_first_node_in_group("Player")
			if player and player.has_method("heal"):
				# RIFLE + PIERCE + WATER COMBO: Handle shielding inside your player's local heal script logic
				player.heal(base_heal)
			modulate = Color(0.3, 0.6, 2.0) # Splash blue

		5: # --- ROCK STATUS ---
			# REVOLVER + POWERFUL + ROCK COMBO EXECUTION PROBABILITIES
			if active_combo == ComboManager.ComboID.REV_EXECUTE:
				var rolled_chance = randf()
				#if monster_type == "elite" and rolled_chance <= 0.20:
					#health -= max_health * 0.50
					#print("CRITICAL SPLIT: Elite Target Executed for 50% Max HP!")
				#elif monster_type == "boss" and rolled_chance <= 0.10:
					#health -= max_health * 0.25
					#print("CRITICAL SPLIT: Boss Target Executed for 25% Max HP!"
				if rolled_chance <= 0.5:
					health -= MAX_HEALTH * 0.50

func apply_armor_break(multiplier_value: float):
	armor_break_multiplier = multiplier_value
	
	# Optional visual feedback: Tint the monster slightly purple/vulnerable
	var sprite = find_child("Sprite2D") as Sprite2D
	if sprite:
		sprite.modulate = Color(1.3, 0.7, 1.3, 1.0)
		
func count_kill() -> void:
	EventManager.enemy_killed.emit()
