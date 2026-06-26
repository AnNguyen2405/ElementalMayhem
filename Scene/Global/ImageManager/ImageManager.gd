# integrated HTTP caller inside this Manager
extends Node
signal image_loaded(texture: ImageTexture)
var http_client: HTTPRequest

func download_weapon_icon(url: String) -> ImageTexture:
	# Create a temporary, personal HTTPRequest node for this specific caller
	var http_client = HTTPRequest.new()
	add_child(http_client)
	
	var error = http_client.request(url)
	if error != OK:
		http_client.queue_free()
		return null
	
	# Pause right here until THIS specific download finishes
	# Response format: (result, response_code, headers, body)
	var response = await http_client.request_completed
	var response_code = response[1]
	var body = response[3]
	
	# Clean up the temporary node out of memory
	http_client.queue_free()
	
	if response_code == 200:
		var image = Image.new()
		# no load_from_buffer
		if image.load_png_from_buffer(body) == OK:
			print("Image successfully rendered!")
			return ImageTexture.create_from_image(image)
	return null
