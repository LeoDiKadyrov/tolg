extends Control

signal message_sent(message: String)
signal dialogue_closed

# --- Responsive Settings ---
# This ratio is now only for calculating the font size.
# The panel's size is controlled by its anchors in the scene.
var font_size_ratio = 0.03 # Font size will be ~3% of the screen height.
# -------------------------

func _ready():
	# Connect to the viewport's size_changed signal to make fonts responsive
	get_viewport().size_changed.connect(update_font_size)

	# Run the font update function once at the start
	update_font_size()
	
	# Connect signals for buttons and input fields
	var vbox = $PanelContainer/MarginContainer/VBoxContainer
	vbox.get_node("SendButton").pressed.connect(_on_send_button_pressed)
	vbox.get_node("MessageInput").text_submitted.connect(_on_message_submitted)
	vbox.get_node("MessageInput").text_changed.connect(_on_message_changed)
	
	# Grab focus so the player can start typing immediately
	vbox.get_node("MessageInput").grab_focus()
	
	# Disable the send button until the user types something
	vbox.get_node("SendButton").disabled = true

# This function now ONLY handles font sizing.
func update_font_size():
	var screen_height = get_viewport().get_visible_rect().size.y
	
	# Calculate a new font size, ensuring it doesn't get smaller than 14.
	var new_font_size = max(14, int(screen_height * font_size_ratio))
	
	var vbox = $PanelContainer/MarginContainer/VBoxContainer
	
	# Apply the new font size to all elements
	vbox.get_node("Title").add_theme_font_size_override("font_size", new_font_size)
	vbox.get_node("MessageInput").add_theme_font_size_override("font_size", new_font_size)
	vbox.get_node("SendButton").add_theme_font_size_override("font_size", new_font_size)

func _on_send_button_pressed():
	_send_message()

func _on_message_submitted(text: String):
	_send_message()

func _on_message_changed(new_text: String):
	var send_button = $PanelContainer/MarginContainer/VBoxContainer/SendButton
	send_button.disabled = new_text.strip_edges().is_empty()

func _send_message():
	var message_input = $PanelContainer/MarginContainer/VBoxContainer/MessageInput
	var current_message = message_input.text.strip_edges()
	
	if not current_message.is_empty():
		message_sent.emit(current_message)
	
	_close_dialogue()

func _close_dialogue():
	dialogue_closed.emit()
	queue_free()
