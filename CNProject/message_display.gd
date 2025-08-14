extends Control

func _ready():
	# Ensure chat is visible above game elements
	z_index = 100

func add_message(player_name: String, message: String, is_left_player: bool):
	var message_label = Label.new()
	message_label.text = player_name + ": " + message
	
	# Color code messages based on player side
	if is_left_player:
		message_label.add_theme_color_override("font_color", Color.BLUE)
	else:
		message_label.add_theme_color_override("font_color", Color.PINK)
	
	# Add timestamp
	var time = Time.get_time_string_from_system()
	message_label.text += " [" + time + "]"
	
	# Add to message list
	$MessageContainer/Messages/MessageList.add_child(message_label)
	
	# Auto-scroll to bottom
	await get_tree().process_frame
	$MessageContainer/Messages.scroll_vertical = $MessageContainer/Messages/MessageList.size.y

func clear_messages():
	# Remove all messages except the title
	for child in $MessageContainer/Messages/MessageList.get_children():
		child.queue_free() 