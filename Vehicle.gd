extends VehicleBody3D
class_name Vehicle

# Vehicle specifiers
var vehicle_name: String = "" # Name of the vehicle. This will be player ID or CPU ID. Node already owns "name".
var power: float = 0.0 # Power is filled by 100, increment power by 1 point per trick or dangerous driving you do. Power is incremented per 100 points.
var _power_bar: int = 3 # Number of Power Bars (3 bars = 300 power points)
var suspicion_meter: float = 0.0 # Sus is measured 0 - 100.
var _suspicion_phase: int = 0 # Sus is measured in 3 phases.
var speed: float = 0.0 # Speed of the vehicle. This is a float value that can be incremented or decremented by the player or CPU.

# is it AI?
@export var is_ai: bool = false # If this vehicle is controlled by AI or not.

# AI Specifiers: Exposed to the editor.
@export var ai_level: int = 1 # AI Level. 1 is easy, 2 is medium, 3 is hard. This will affect the AI's driving behaviour and how aggressive they are.
@export var ai_reaction_time: float = 1.0 # AI Reaction Time. This will affect how quickly the AI reacts to the player's driving behaviour. Lower is better.
@export var ai_aggression: float = 1.0 # AI Aggression. This will affect how aggressive the AI is in terms of triggering accidents and shortcuts. Higher is more aggressive.
@export var ai_driving_skill: float = 1.0 # AI Driving Skill. This will affect how well the AI drives and how well they can avoid accidents. Higher is better.
@export var rubber_banding_factor: float = 1.0 # Rubber Banding Factor. This will affect how much the AI will rubber band to catch up to the player. Higher is more rubber banding.
# We need an AI controller. :)

# Booleans 
var rubber_banding: bool = false # If the AI is rubber banding or not. Rubber banding is when the AI is behind the player, it will speed up to catch up to the player.

# Vehicle Exposed Specifiers
@export var max_speed: float = 100.0 # Max speed of the vehicle
@export var acceleration: float = 10.0 # Acceleration of the vehicle
@export var braking_power: float = 10.0 # Breaking power of the vehicle
@export var handling: float = 10.0 # Handling of the vehicle

# Vehicle Object Specifiers
var vehicle_body: RigidBody3D = null # The vehicle's body.
var vehicle_mesh: MeshInstance3D = null # The vehicle's mesh.
var vehicle_camera: Camera3D = null # The vehicle's camera.
var vehicle_wheels: Array[RigidBody3D] = [] # The vehicle's wheels. This will be an array of Wheel objects.

# UI Specifiers
var power_bar_ui: TextureProgressBar = null # UI element for the power bar
var suspicion_meter_ui: TextureProgressBar = null # UI element for the suspicion meter

# Description of the Meridian Squadron's behaviour and how it reacts to the player's driving behaviour.
# Phase 1: Meridian Squadron observes driving behaviour, increasing tension
# Phase 2: Meridian Squadron starts to attack the player, increasing tension
# Phase 3: Meridian Squadron is fully aware and begins triggering accidents on the player.

# Checks if the vehicle can do X, Y, or Z.
var can_trigger_minor_accident: bool = false # Drains 1 power bar
var can_trigger_major_accident: bool = false # Drains 3 power bars. This is a game-changer
var can_trigger_suspicious_accident: bool = false # Drains 3 power bars. This is a game-changer
var can_trigger_shortcut: bool = false # Drains 1 power bar

# Meridian Squadron checker if they can attack the player.
var is_meridia_attacking: bool = false # Meridian Squadron is attacking the player.

func _init(playerName: String = "", vehicleSpeed: float = 0.0) -> void:
	vehicle_name = playerName
	speed = vehicleSpeed

func _ready() -> void:
	if vehicle_body == null:
		vehicle_body = RigidBody3D.new()
	if vehicle_body.get_parent() == null:
		add_child(vehicle_body)

func IncrementPower(points: float) -> void:
	if points >= 100:
		_power_bar += 1
		power = 0

func IncrementSpeed(points: float) -> void:
	speed += points
	if speed > max_speed:
		speed = max_speed

# Couple helper functions to check if the vehicle can trigger an accident or shortcut
func CanTriggerAccident() -> bool:
	can_trigger_minor_accident = _power_bar >= 1
	can_trigger_major_accident = _power_bar >= 3
	can_trigger_suspicious_accident = _power_bar >= 3
	return can_trigger_minor_accident or can_trigger_major_accident or can_trigger_suspicious_accident

func CanTriggerShortcut() -> bool:
	can_trigger_shortcut = _power_bar >= 1
	return can_trigger_shortcut

# This is the only boolean we need to check if the Meridian Squadron can attack the player.
# In terms of triggering accidents, Meridia will have that on their datafile.
func CanMeridiaAttack() -> bool:
	is_meridia_attacking = GetSuspicionPhase() >= 2
	return is_meridia_attacking

# This function is disgusting. Thanks intellisense. 
func GetSuspicionPhase() -> float:
	if suspicion_meter < 33.3:
		_suspicion_phase = 1
	elif suspicion_meter >= 33.3 and suspicion_meter < 66.6:
		_suspicion_phase = 2
	elif suspicion_meter >= 66.6:
		_suspicion_phase = 3
	return _suspicion_phase

func GetPowerBar() -> int:
	return _power_bar
