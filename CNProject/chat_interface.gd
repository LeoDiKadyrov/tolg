extends CanvasLayer

var is_expanded = true

# --- Responsive Settings ---
# You can adjust these ratios to change the chat's relative size.
var chat_width_ratio = 0.4  # Chat will be 40% of the screen width.
var expanded_height_ratio = 0.25 # Chat will be 25% of screen height when expanded.
var collapsed_height_ratio = 0.05 # Chat will be 5% of screen height when collapsed.
var font_size_ratio = 0.02 # Font size will be ~2% of the screen height.
# -------------------------

func _ready():
	# Connect signals for the toggle button and window resizing.
	$ChatContainer/ChatHeader/ToggleButton.pressed.connect(_on_toggle_button_pressed)
	get_viewport().size_changed.connect(update_chat_layout)
	
	# Run the layout function once at the start to set the initial size and position.
	update_chat_layout()

func add_message(player_name: String, message: String, is_left_player: bool):
	var message_container = HBoxContainer.new()
	
	# Player name label
	var name_label = Label.new()
	name_label.text = player_name + ": "
	
	# Use slightly more vibrant colors for better readability on a black background
	if is_left_player:
		name_label.add_theme_color_override("font_color", Color.DEEP_SKY_BLUE)
	else:
		name_label.add_theme_color_override("font_color", Color.VIOLET)
	
	# Message label
	var message_label = Label.new()
	message_label.text = message
	message_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL # Allows text to wrap
	message_label.autowrap_mode = TextServer.AUTOWRAP_WORD
	
	# Add labels to the message container
	message_container.add_child(name_label)
	message_container.add_child(message_label)
	
	# Add the new message to the list
	$ChatContainer/ChatMessages/MessageList.add_child(message_container)
	
	# Update the font size for the newly added message
	update_font_size()
	
	# Wait for one frame so the container can update its size, then scroll to the bottom.
	await get_tree().process_frame
	$ChatContainer/ChatMessages.get_v_scroll_bar().call_deferred("set_value", 99999)

func _on_toggle_button_pressed():
	is_expanded = !is_expanded
	$ChatContainer/ChatMessages.visible = is_expanded
	
	if is_expanded:
		$ChatContainer/ChatHeader/ToggleButton.text = "▼"
	else:
		$ChatContainer/ChatHeader/ToggleButton.text = "▲"
	
	# Update the layout every time the button is pressed.
	update_chat_layout()

# This function now handles all responsive sizing and positioning.
func update_chat_layout():
	var screen_size = get_viewport().get_visible_rect().size
	var chat_container = $ChatContainer

	# Calculate responsive width and height based on the defined ratios.
	var current_width = screen_size.x * chat_width_ratio
	var current_height = screen_size.y * (expanded_height_ratio if is_expanded else collapsed_height_ratio)

	chat_container.size = Vector2(current_width, current_height)
	
	# Calculate responsive position for bottom-center alignment.
	var chat_x = (screen_size.x - current_width) / 2
	var chat_y = screen_size.y - current_height - 20 # 20px margin from bottom

	chat_container.position = Vector2(chat_x, chat_y)
	
	# Update font sizes for all text elements.
	update_font_size()

# This function updates the font size of all chat elements.
func update_font_size():
	var screen_height = get_viewport().get_visible_rect().size.y
	# Calculate a new font size, ensuring it doesn't get smaller than 12.
	var new_font_size = max(12, int(screen_height * font_size_ratio))

	# Update title font size
	$ChatContainer/ChatHeader/ChatTitle.add_theme_font_size_override("font_size", new_font_size)
	
	# Loop through all existing messages and update their font size.
	for message_node in $ChatContainer/ChatMessages/MessageList.get_children():
		if message_node is HBoxContainer:
			for label_node in message_node.get_children():
				if label_node is Label:
					label_node.add_theme_font_size_override("font_size", new_font_size)
