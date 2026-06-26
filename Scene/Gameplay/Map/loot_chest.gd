extends Area2D

var loot_path = load("res://Scene/Gameplay/weapon/loot_drop.tscn")
var loot_item
var looted: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	loot_item = loot_path.instantiate()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func take_damage() -> void:
	if not looted:
		print("CHEST HIT")
		var label = Label.new()
		var custom_font = load("res://webfontkit-BoldPixels/boldpixels.ttf")
		label.add_theme_font_override("font", custom_font)
		label.text = "CHEST HIT!"
		label.add_theme_color_override("font_color", "red")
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
		# once per chest
		looted = true
		add_child(loot_item)
	
