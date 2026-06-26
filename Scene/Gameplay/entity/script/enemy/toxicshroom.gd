extends BaseMonster

var last_direction = Vector2.RIGHT

func _physics_process(_delta: float) -> void:
	if not is_alive:
		velocity = Vector2.ZERO
		return
		
	# weapon interaction
	if status_timer > 0.0:
		status_timer -= _delta
	if status_timer <= 0.0:
		clear_statuses()

	# Process Flame ticks every 0.5 seconds
	if is_burning and status_timer > 0.0:
		tick_timer += _delta
		if tick_timer >= 0.5:
			tick_timer = 0.0
			health -= burn_tick_damage
			if health_bar: health_bar.update_health(health)
	# end weapon interaction

	if is_attacking:
		velocity = Vector2.ZERO 
	elif target:
		var distance = position.distance_to(target.position)
		if distance > STOP_DISTANCE:
			var direction = (target.position - position).normalized()
			velocity = direction * speed
			if direction.x != 0:
				last_direction = direction
		else:
			velocity = Vector2.ZERO 
	else:
		velocity = Vector2.ZERO

	move_and_slide() 
	process_animation() 

func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite_2d.animation.begins_with("attack"):
		is_attacking = false
		check_damage_hit()
	if animated_sprite_2d.animation == "die":
		queue_free() 


func check_damage_hit() -> void:
	var bodies = attack_area.get_overlapping_bodies()
	for body in bodies:
		if body.is_in_group("player") and body.has_method("take_damage"):
			body.take_damage(30, position)

func process_animation() -> void:
	if not is_alive: return

	var current_dist = 9999.0
	if target:
		current_dist = position.distance_to(target.position)

	if hero_in_attack_range or current_dist <= STOP_DISTANCE + 10.0:
		if not is_attacking:
			is_attacking = true
			play_animation("attack", last_direction)
	elif velocity != Vector2.ZERO:
		is_attacking = false
		play_animation("run", last_direction)
	else:
		is_attacking = false
		play_animation("idle", last_direction)

func play_animation(prefix: String, dir: Vector2) -> void:
	animated_sprite_2d.flip_h = (last_direction.x > 0)
	if last_direction.x > 0: attack_area.scale.x = 1
	else: attack_area.scale.x = -1
	animated_sprite_2d.play(prefix + "_left")
