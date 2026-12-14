extends Node

# Hypothesis: Whenever the spline road is changed due to a powerplay, we need to update the spline points. Otherwise, the AI will drive on the old spline points.
# Theory: Spline routes are held by an array of Vector3 points. A major powerplay that changes the road will update the spline points depending on the powerplay's ID data.
# Theory Continued: Major powerplays can cause the most disruption to the road, so we need to update the spline points for the AI. Otherwise implement observational patterns for the AI.
# Note: Observational patterns for the AI will be implemented using a pathfinding algorithm



@export var spline: Spline3D
@export var _splinePoints: Array[Vector3] = [Vector3.ZERO, Vector3.ZERO, Vector3.ZERO]
@export var road_width: float = 10.0
var splineLength: float = 0.0

const powerplay := preload("res://PowerPlay.gd")
var powerplays: Array[powerplay] = []

func _ready() -> void:
	throw_error("Not implemented")





func _process(delta: float) -> void
	if Engine.is_editor_hint():
		return

	if Engine.is_physics_frame():
		return


# We need to continuously update the point of the spline when moved around.
