extends Node

# Power Plays are inspired directly from Split/Second. The player can trigger a power play with enough power bars, then it starts an animation and a shockwave effect on the enemy cars
# Power plays range from minor accidents like a car exploding and flipping over, to major accidents where buildings collapse or a bridge falls apart. 
# Additionally, the player can trigger a shortcut which is a temporary boost in sense, or a suspcious accident which triggers meridia to attack the player.

class PowerPlay:

	# Power Play Specifiers
	enum PowerPlayType { Minor, Major, Suspicious, Shortcut } # Type of the power play
	var can_be_triggered: bool = false # If this can be triggered by the player. Should be accessible by the player to see if that player can trigger it. Same with CPUs.
	var PowerPlayRearmTimer: Timer = null # Timer to rearm the power play if it is repeatable

	@export var is_it_repeatable: bool = false # If this can be triggered multiple times
	@export var name: String = "Balls" # Name of the power play
	@export var type: PowerPlayType = PowerPlayType.Minor # Type of the power play


	func _init(powerPlayName: String, powerPlayType: PowerPlayType, canBeTriggered: bool, isItRepeatable: bool) -> void:
		self.name = powerPlayName
		self.type = powerPlayType
		self.can_be_triggered = canBeTriggered
		self.is_it_repeatable = isItRepeatable
		self.PowerPlayRearmTimer = Timer.new()
		self.PowerPlayRearmTimer.wait_time = 10.0 # Default rearm time is 10 seconds

	func TriggerPowerPlay() -> void:
		if self.can_be_triggered:
			# Trigger the power play animation and shockwave effect here
			print("Power Play Triggered: %s" % self.name)
			self.can_be_triggered = false
			# Start the rearm timer if the power play is repeatable
			if self.is_it_repeatable:
				self.RearmPowerPlay()

	func GetIsItRepeatable() -> bool:
		return self.is_it_repeatable

	func GetCanBeTriggered() -> bool:
		return self.can_be_triggered

	func RearmPowerPlay() -> void:
		if self.is_it_repeatable:
			self.PowerPlayRearmTimer.start()
			await self.PowerPlayRearmTimer.timeout # Wait for the timer to finish
			self.can_be_triggered = true
			


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

