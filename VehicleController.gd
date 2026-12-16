extends Node

var vehicle: vehicle # Create a new instance of the Vehicle class for the player

func _ready() -> void:
	player_vehicle = vehicle.new("player", 0.0)
	add_child(player_vehicle)

# Player Controller
func _input(event: InputEvent) -> void:
	if player_vehicle == null:
		return
	if event.is_action_pressed("ui_up"):
		player_vehicle.increment_speed(1.0) # Increase speed by 1
	elif event.is_action_pressed("ui_down"):
		player_vehicle.increment_speed(-1.0) # Decrease speed by 1
	elif event.is_action_pressed("ui_left") and player_vehicle.vehicle_body:
		# Turn player negative right
		player_vehicle.vehicle_body.apply_torque_impulse(Vector3(0, -1, 0) * player_vehicle.handling)
	elif event.is_action_pressed("ui_right") and player_vehicle.vehicle_body:
		# Turn player right
		player_vehicle.vehicle_body.apply_torque_impulse(Vector3(0, 1, 0) * player_vehicle.handling)
	elif event.is_action_pressed("ui_PowerPlayMinor"):
		print("Minor not implemented")
		# Trigger a minor accident
	elif event.is_action_pressed("ui_PowerPlayMajor"):
		print("Major not implemented")
		# Trigger a major accident
	elif event.is_action_pressed("ui_PowerPlaySuspicious"):
		print("Suspicious not implemented")
		# Trigger a suspicious accident
	elif event.is_action_pressed("ui_PowerPlayShortcut"):
		print("Shortcut not implemented")
		# Trigger a shortcut
