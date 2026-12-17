extends Node
class_name PowerPlay
# Power Plays are inspired directly from Split/Second. The player can trigger a power play with enough power bars, then it starts an animation and a shockwave effect on the enemy cars
# Power plays range from minor accidents like a car exploding and flipping over, to major accidents where buildings collapse or a bridge falls apart. 
# Additionally, the player can trigger a shortcut which is a temporary boost in sense, or a suspcious accident which triggers meridia to attack the player.

# Power Play Specifiers
enum power_play_type { Minor, Major, Suspicious, Shortcut } # Type of the power play
enum power_play_state_enum { Idle, Animating, Completed } # State of the power play
var can_be_triggered: bool = false # If this can be triggered by the player. Should be accessible by the player to see if that player can trigger it. Same with CPUs.
var power_play_rearm_timer: Timer = null # Timer to rearm the power play if it is repeatable

var power_play_state: power_play_state_enum = power_play_state_enum.Idle # State of the power play
@export var power_play_timeline: AnimationPlayer = null # Timeline to play the power play animation

# Power Play Properties
@export var is_it_repeatable: bool = false # If this can be triggered multiple times
@export var power_play_name: String = "Unreal Sucks" # Name of the power play. Node already owns "name".
@export var type: power_play_type = power_play_type.Minor # Type of the power play

# Power Play Animation & Shockwave Effect Properties.
@export var power_play_animation: Animation = null # Animation to play when the power play is triggered
@export var power_play_shockwave_effect: Node3D = null # Shockwave effect to play when the power play is triggered
@export var shockwave_width: float = 10.0 # Width of the shockwave effect
@export var shockwave_power: float = 10.0 # Power of the shockwave effect


func _init(powerPlayName: String = "Unreal Sucks", powerPlayType: power_play_type = power_play_type.Minor, canBeTriggered: bool = false, isItRepeatable: bool = false) -> void:
	power_play_name = powerPlayName
	type = powerPlayType
	can_be_triggered = canBeTriggered
	is_it_repeatable = isItRepeatable

func _ready() -> void:
	power_play_rearm_timer = Timer.new()
	power_play_rearm_timer.wait_time = 10.0 # Default rearm time is 10 seconds
	power_play_rearm_timer.one_shot = true
	add_child(power_play_rearm_timer)

func TriggerPowerPlay() -> void:
	if can_be_triggered:
		# Trigger the power play animation and shockwave effect here
		print("Power Play Triggered: %s" % power_play_name)
		can_be_triggered = false
		# Start the rearm timer if the power play is repeatable
		if is_it_repeatable:
			RearmPowerPlay()

func PlayShockwave(shockwave_width: float = 10.0, shockwave_power: float = 10.0) -> void:
	pass
	# find all cars in the shockwave point?
		 

# When animating, use a timeline to play the full animation and trigger the power state.

func FindAllCarsinShockwave() -> Array[Vector3]:
	var cars: Array[Vehicle] = get_tree().get_nodes_in_group("cars")
	return cars

func GetIsItRepeatable() -> bool:
	return is_it_repeatable

func GetCanBeTriggered() -> bool:
	return can_be_triggered

func RearmPowerPlay() -> void:
	if is_it_repeatable and power_play_rearm_timer and is_inside_tree():
		power_play_rearm_timer.start()
		await power_play_rearm_timer.timeout # Wait for the timer to finish
		can_be_triggered = true
