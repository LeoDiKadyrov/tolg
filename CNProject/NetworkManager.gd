# NetworkManager.gd
extends Node

# Signal to notify when connected to the relay
signal relay_connected

func _ready():
	# Connect to the relay server when the game starts
	# Replace the default URL if you are self-hosting a NodeTunnel relay
	NodeTunnel.connect_to_relay("wss://relay.nodetunnel.net")

	# Wait for the connection to be established
	var success = await NodeTunnel.relay_connected
	if success:
		print("Successfully connected to the relay server!")
		# Let other parts of the game know we are connected
		emit_signal("relay_connected")
	else:
		print("Failed to connect to the relay server.")
