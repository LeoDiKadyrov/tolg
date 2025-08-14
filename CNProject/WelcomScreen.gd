# WelcomScreen.gd
extends Control

# --- UI NODES ---
@onready var online_id_input = $LineEdit # Assign your LineEdit node
@onready var host_button = $HostButton # Assign your Host button
@onready var join_button = $JoinButton # Assign your Join button
@onready var random_match_button = $RandomMatchButton # Assign your Random Match button
@onready var status_label = $StatusLabel # Add a Label node to show status

# --- NETWORKING ---
# We create the NodeTunnel object ourselves instead of relying on a global one.
var peer = NodeTunnelPeer.new()
const RANDOM_MATCHMAKING_ID = "RANDOM_PONG_GAME"

func _ready():
	# Disable buttons until we are connected to the relay
	host_button.disabled = true
	join_button.disabled = true
	random_match_button.disabled = true
	
	# Set the multiplayer peer
	multiplayer.set_multiplayer_peer(peer)
	
	# Connect to signals to know when we are connected/disconnected
	peer.relay_connected.connect(_on_relay_connected)
	peer.relay_disconnected.connect(_on_relay_disconnected)
	
	# Start connecting to the relay server
	status_label.text = "Connecting to server..."
	peer.connect_to_relay("relay.nodetunnel.io", 9998)

# --- SIGNAL HANDLERS ---

func _on_relay_connected():
	status_label.text = "Connected! Enter an ID to host or join."
	host_button.disabled = false
	join_button.disabled = false
	random_match_button.disabled = false

func _on_relay_disconnected():
	status_label.text = "Disconnected from server."
	host_button.disabled = true
	join_button.disabled = true
	random_match_button.disabled = true

func _on_host_button_pressed():
	var online_id = online_id_input.text
	if online_id.is_empty():
		online_id = generate_random_id()
		online_id_input.text = online_id
	
	peer.host()
	await peer.hosting
	get_tree().change_scene_to_file("res://server_game_screen.tscn")

func _on_join_button_pressed():
	var online_id = online_id_input.text
	if online_id.is_empty():
		status_label.text = "Please enter an Online ID to join."
		return

	peer.join(online_id)
	get_tree().change_scene_to_file("res://client_game_screen.tscn")

func _on_random_match_button_pressed():
	status_label.text = "Looking for a random game..."
	
	# This part needs a more robust implementation, but for now,
	# we will try to join. If it fails, we host.
	var success = await peer.join(RANDOM_MATCHMAKING_ID)
	if success:
		get_tree().change_scene_to_file("res://client_game_screen.tscn")
	else:
		peer.host()
		await peer.hosting
		get_tree().change_scene_to_file("res://server_game_screen.tscn")

# --- HELPER FUNCTIONS ---

func generate_random_id(length: int = 4) -> String:
	var letters = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
	var random_id = ""
	for i in range(length):
		random_id += letters[randi() % letters.length()]
	return random_id
