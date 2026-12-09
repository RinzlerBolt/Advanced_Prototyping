extends Node

# Note to self: No 'Struct' but there is 'class'
class Vehicle:

	# Vehicle specifiers
	var name: String = "" # Name of the vehicle. This will be player ID or CPU ID.
	var speed: float = 0.0 # Speed is incremented by the player and the gas pedal
	var power: float = 0.0 # Power is filled by 100, increment power by 1 point per trick or dangerous driving you do. Power is incremented per 100 points.
	var _powerBar = 3 # Number of Power Bars (3 bars = 300 power points)
	var suspicisionMeter = 0.0 # Sus is measured 0 - 100.
	var _suspicionPhase = 0.0 # Sus is measured in 3 phases.

	# UI Specifiers
	var powerBarUI: TextureProgressBar = null # UI element for the power bar
	var suspicionMeterUI: TextureProgressBar = null # UI element for the suspicion meter

	# Description of the Meridian Squadron's behaviour and how it reacts to the player's driving behaviour.
	# Phase 1: Meridian Squadron observes driving behaviour, increasing tension
	# Phase 2: Meridian Squadron starts to attack the player, increasing tension
	# Phase 3: Meridian Squadron is fully aware and begins triggering accidents on the player.

	# Checks if the vehicle can do X, Y, or Z.
	var canTriggerMinorAccident: bool = false # Drains 1 power bar
	var canTriggerMajorAccident: bool = false # Drains 3 power bars. This is a game-changer
	var canTriggerSuspiciousAccident: bool = false # Drains 3 power bars. This is a game-changer
	var canTriggerShortcut: bool = false # Drains 1 power bar
	
	# Meridian Squadron checker if they can attack the player.
	var isMeridiaAttacking: bool = false # Meridian Squadron is attacking the player.

	func _init(playerName: String, vehicleSpeed: float) -> void:
		self.name = playerName
		self.speed = vehicleSpeed

	func IncrementPower(points: float) -> void:
		if points >= 100:
			self._powerBar += 1
			self.power = 0

	# Couple helper functions to check if the vehicle can trigger an accident or shortcut
	func CanTriggerAccident() -> bool:
		canTriggerMinorAccident = self.powerBar >= 1
		canTriggerMajorAccident = self.powerBar >= 3
		canTriggerSuspiciousAccident = self.powerBar >= 3
		return self.canTriggerMinorAccident or self.canTriggerMajorAccident or self.canTriggerSuspiciousAccident
			 
	func CanTriggerShortcut() -> bool:
		canTriggerShortcut = self.powerBar >= 1
		return self.canTriggerShortcut

	# This is the only boolean we need to check if the Meridian Squadron can attack the player.
	# In terms of triggering accidents, Meridia will have that on their datafile.
	func CanMeridiaAttack() -> bool:
		isMeridiaAttacking = self.suspicionPhase >= 2
		return self.isMeridiaAttacking

	# This function is disgusting. Thanks intellisense. 
	func GetSuspicionPhase() -> float:
		if self._suspicisionMeter < 33.3:
			self._suspicionPhase = 1
		elif self._suspicisionMeter >= 33.3 and self._suspicisionMeter < 66.6:
			self._suspicionPhase = 2
		elif self._suspicisionMeter >= 66.6:
			self._suspicionPhase = 3
		return self._suspicionPhase
	
	func GetPowerBar() -> int:
		return self._powerBar

var playerVehicle: Vehicle = Vehicle.new("Player", 0.0)


# Start function
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Player Controller
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_up"):
		playerVehicle.speed += 1.0
	elif event.is_action_pressed("ui_down"):
		playerVehicle.speed -= 1.0
	elif event.is_action_pressed("ui_left"):
		playerVehicle.suspicionMeter += 1.0
	elif event.is_action_pressed("ui_right"):
		playerVehicle.suspicionMeter -= 1.0

func SpeedIncrement(float input) -> void:
	playerVehicle.speed += input

# Called every frame. 'delta' is the elapsed time since the previous frame. 
# Same as upate in Unity. :)
func _process(delta: float) -> void:
	pass
