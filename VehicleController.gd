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
	if event.is_action_pressed("accelerate"):
		vehicle.increment_speed(1.0) # Increase speed by 1
	elif event.is_action_pressed("brake"):
		vehicle.increment_speed(-1.0) # Decrease speed by 1
	elif event.is_action_pressed("steer_left") and vehicle.vehicle_body:
		# Turn player negative right
		vehicle.vehicle_body.apply_torque_impulse(Vector3(0, -1, 0) * vehicle.handling)
	elif event.is_action_pressed("steer_right") and vehicle.vehicle_body:
		# Turn player right
		vehicle.vehicle_body.apply_torque_impulse(Vector3(0, 1, 0) * vehicle.handling)
	elif event.is_action_pressed("power_play_minor"):
		print("Minor not implemented")
		# Trigger a minor accident
	elif event.is_action_pressed("power_play_major"):
		print("Major not implemented")
		# Trigger a major accident
	elif event.is_action_pressed("power_play_suspicious"):
		print("Suspicious not implemented")
		# Trigger a suspicious accident
	elif event.is_action_pressed("gearshift_up"):
		print("Gearshift up not implemented")
		# Shift up a gear
	elif event.is_action_pressed("gearshift_down"):
		print("Gearshift down not implemented")
		# Shift down a gear
	elif event.is_action_pressed("camera_look_back"):
		print("Camera look back not implemented")
		# Look back
	elif event.is_action_pressed("camera_look_forward"):
		print("Camera look front not implemented")
		# Look front
	elif event.is_action_pressed("camera_look_left"):
		print("Camera look left not implemented")
		# Look left
	elif event.is_action_pressed("camera_look_right"):
		print("Camera look right not implemented")
