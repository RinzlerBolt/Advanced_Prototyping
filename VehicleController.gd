extends Node

const vehicle := preload("res://Vehicle.gd") # I need to do something here lmao.
var playerVehicle: vehicle = vehicle.new() # Create a new instance of the Vehicle class for the player

# Player Controller
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_up"):
		playerVehicle.incrementSpeed(1.0) # Increase speed by 1
	elif event.is_action_pressed("ui_down"):
		playerVehicle.incrementSpeed(-1.0) # Decrease speed by 1
	elif event.is_action_pressed("ui_left"):
		# Turn player negative right
		playerVehicle.vehicleBody.apply_torque_impulse(Vector3(0, -1, 0) * playerVehicle.Handling)
	elif event.is_action_pressed("ui_right"):
		# Turn player right
		playerVehicle.vehicleBody.apply_torque_impulse(Vector3(0, 1, 0) * playerVehicle.Handling)