extends Node

const vehicle := preload("res://Vehicle.gd")
var playerVehicle: vehicle # Create a new instance of the Vehicle class for the player

func _ready() -> void:
	playerVehicle = vehicle.new("player", 0.0)
	add_child(playerVehicle)

# Player Controller
func _input(event: InputEvent) -> void:
	if playerVehicle == null:
		return
	if event.is_action_pressed("ui_up"):
		playerVehicle.IncrementSpeed(1.0) # Increase speed by 1
	elif event.is_action_pressed("ui_down"):
		playerVehicle.IncrementSpeed(-1.0) # Decrease speed by 1
	elif event.is_action_pressed("ui_left") and playerVehicle.vehicleBody:
		# Turn player negative right
		playerVehicle.vehicleBody.apply_torque_impulse(Vector3(0, -1, 0) * playerVehicle.Handling)
	elif event.is_action_pressed("ui_right") and playerVehicle.vehicleBody:
		# Turn player right
		playerVehicle.vehicleBody.apply_torque_impulse(Vector3(0, 1, 0) * playerVehicle.Handling)
