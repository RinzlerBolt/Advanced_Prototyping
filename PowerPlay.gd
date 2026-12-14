extends Node

# Power Plays are inspired directly from Split/Second. The player can trigger a power play with enough power bars, then it starts an animation and a shockwave effect on the enemy cars
# Power plays range from minor accidents like a car exploding and flipping over, to major accidents where buildings collapse or a bridge falls apart. 
# Additionally, the player can trigger a shortcut which is a temporary boost in sense, or a suspcious accident which triggers meridia to attack the player.

# Power Play Specifiers
enum PowerPlayType { Minor, Major, Suspicious, Shortcut } # Type of the power play
enum PowerPlayState { Idle, Animating, Completed } # State of the power play
var can_be_triggered: bool = false # If this can be triggered by the player. Should be accessible by the player to see if that player can trigger it. Same with CPUs.
var PowerPlayRearmTimer: Timer = null # Timer to rearm the power play if it is repeatable

var powerPlayState: PowerPlayState = PowerPlayState.Idle # State of the power play
@export var powerPlayTimeline: AnimationPlayer = null # Timeline to play the power play animation

# Power Play Properties
@export var is_it_repeatable: bool = false # If this can be triggered multiple times
@export var power_play_name: String = "Unreal Sucks" # Name of the power play. Node already owns "name".
@export var type: PowerPlayType = PowerPlayType.Minor # Type of the power play

# Power Play Animation & Shockwave Effect Properties.
@export var powerPlayAnimation: Animation = null # Animation to play when the power play is triggered
@export var powerPlayShockwaveEffect: Node3D = null # Shockwave effect to play when the power play is triggered
@export var ShockwaveWidth: float = 10.0 # Width of the shockwave effect
@export var ShockwavePower: float = 10.0 # Power of the shockwave effect


func _init(powerPlayName: String = "Unreal Sucks", powerPlayType: PowerPlayType = PowerPlayType.Minor, canBeTriggered: bool = false, isItRepeatable: bool = false) -> void:
	power_play_name = powerPlayName
	type = powerPlayType
	can_be_triggered = canBeTriggered
	is_it_repeatable = isItRepeatable

func _ready() -> void:
	PowerPlayRearmTimer = Timer.new()
	PowerPlayRearmTimer.wait_time = 10.0 # Default rearm time is 10 seconds
	PowerPlayRearmTimer.one_shot = true
	add_child(PowerPlayRearmTimer)

func TriggerPowerPlay() -> void:
	if can_be_triggered:
		# Trigger the power play animation and shockwave effect here
		print("Power Play Triggered: %s" % power_play_name)
		can_be_triggered = false
		# Start the rearm timer if the power play is repeatable
		if is_it_repeatable:
			RearmPowerPlay()

# When animating, use a timeline to play the full animation and trigger the power state.

func GetIsItRepeatable() -> bool:
	return is_it_repeatable

func GetCanBeTriggered() -> bool:
	return can_be_triggered

func RearmPowerPlay() -> void:
	if is_it_repeatable and PowerPlayRearmTimer and is_inside_tree():
		PowerPlayRearmTimer.start()
		await PowerPlayRearmTimer.timeout # Wait for the timer to finish
		can_be_triggered = true
