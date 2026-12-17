extends Node
class_name VehicleController


@export var vehicle: Vehicle = null # Points to the vehicle node in the scene tree

func _ready() -> void:
	vehicle = Vehicle.new("player")
	add_child(vehicle)

# Player Controller
func _input(event: InputEvent) -> void:
	if vehicle == null:
		return
	if event.is_action_pressed("ui_up"):
		vehicle.increment_speed(1.0) # Increase speed by 1
	elif event.is_action_pressed("ui_down"):
		vehicle.increment_speed(-1.0) # Decrease speed by 1
	elif event.is_action_pressed("ui_left") and vehicle.vehicle_body:
		# Turn player negative right
		vehicle.vehicle_body.apply_torque_impulse(Vector3(0, -1, 0) * vehicle.handling)
	elif event.is_action_pressed("ui_right") and vehicle.vehicle_body:
		# Turn player right
		vehicle.vehicle_body.apply_torque_impulse(Vector3(0, 1, 0) * vehicle.handling)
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
