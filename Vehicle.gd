extends Node

# Note to self: No 'Struct' but there is 'class'
class Vehicle:


	# Vehicle specifiers
	var name: String = "" # Name of the vehicle. This will be player ID or CPU ID.
	var power: float = 0.0 # Power is filled by 100, increment power by 1 point per trick or dangerous driving you do. Power is incremented per 100 points.
	var _powerBar = 3 # Number of Power Bars (3 bars = 300 power points)
	var suspicisionMeter = 0.0 # Sus is measured 0 - 100.
	var _suspicionPhase = 0.0 # Sus is measured in 3 phases.
	var speed: float = 0.0 # Speed of the vehicle. This is a float value that can be incremented or decremented by the player or CPU.

	# is it AI?
	@export var isAI: bool = false # If this vehicle is controlled by AI or not.

	# AI Specifiers: Exposed to the editor.
	@export var AILevel: int = 1 # AI Level. 1 is easy, 2 is medium, 3 is hard. This will affect the AI's driving behaviour and how aggressive they are.
	@export var AIReactionTime: float = 1.0 # AI Reaction Time. This will affect how quickly the AI reacts to the player's driving behaviour. Lower is better.
	@export var AIAggression: float = 1.0 # AI Aggression. This will affect how aggressive the AI is in terms of triggering accidents and shortcuts. Higher is more aggressive.
	@export var AIDrivingSkill: float = 1.0 # AI Driving Skill. This will affect how well the AI drives and how well they can avoid accidents. Higher is better.
	@export var RubberBandingFactor: float = 1.0 # Rubber Banding Factor. This will affect how much the AI will rubber band to catch up to the player. Higher is more rubber banding.
	# We need an AI controller. :)
	
	# Booleans 
	var rubberBanding: bool = false # If the AI is rubber banding or not. Rubber banding is when the AI is behind the player, it will speed up to catch up to the player.

	# Vehicle Exposed Specifiers
	@export var MaxSpeed: float = 100.0 # Max speed of the vehicle
	@export var Aceeleration: float = 10.0 # Acceleration of the vehicle
	@export var BreakingPower: float = 10.0 # Breaking power of the vehicle
	@export var Handling: float = 10.0 # Handling of the vehicle

	# Vehicle Object Specifiers
	var vehicleBody: RigidBody3D = null # The vehicle's body.
	var vehicleMesh: MeshInstance3D = null # The vehicle's mesh.
	var vehicleCamera: Camera3D = null # The vehicle's camera.
	var vehicleWheels: Array[RigidBody3D] = [] # The vehicle's wheels. This will be an array of Wheel objects.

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

	func IncrementSpeed (points: float) -> void:
		self.speed += points
		if self.speed > self.MaxSpeed:
			self.speed = self.MaxSpee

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
