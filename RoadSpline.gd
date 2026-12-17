@tool
extends Path3D

# Hypothesis: Whenever the spline road is changed due to a powerplay, we need to update the spline points. Otherwise, the AI will drive on the old spline points.
# Theory: Spline routes are held by an array of Vector3 points. A major powerplay that changes the road will update the spline points depending on the powerplay's ID data.
# Theory Continued: Major powerplays can cause the most disruption to the road, so we need to update the spline points for the AI. Otherwise implement observational patterns for the AI.
# Note: Observational patterns for the AI will be implemented using a pathfinding algorithm
# Concept: RoadSpline is a node that holds a spline and a list of points. The spline is used to define the road, and the points are used to define the road's width.
# Plan: When using the spline to grab parts for the PowerPlay, we are going to space them on points in the spline, by defining new points in the codebase.

var power_plays: Array[PowerPlay] = [] # Create a new instance of the PowerPlay class for the powerplay

class Point: 
	var position: Vector3

@export var _spline_points: Array[Vector3] = [Vector3.ZERO, Vector3.ZERO, Vector3.ZERO]:
	set(value):
		_spline_points = value
		_rebuild_spline()

@export var road_width: float = 10.0
var spline_length: float = 0.0

@export var spacing: float = 2.0:
	set(value):
		spacing = max(0.1, value)
		_rebuild_spline()

func _ready() -> void:
	if Engine.is_editor_hint():
		curve_changed.connect(_rebuild_spline)

func _add_power_play_point(power_play: PowerPlay, power_play_ID: int = 0) -> void:
	# We add a new point on the spline. Thankfully, between the splines they are measured between 0 and 1, so finding the correct point is easy.
	var newPoint = Path3D.curve.get_point_position(power_play_ID)
	newPoint.x += power_play.position.x
	newPoint.y += power_play.position.y
	newPoint.z += power_play.position.z
	_spline_points.append(newPoint)
	_rebuild_spline()

func _remove_power_play_point(power_play: PowerPlay, power_play_ID: int = 0) -> void:
	_spline_points.remove_at(power_play_ID)
	_rebuild_spline()

func get_bezier_segment(path: Path3D, idx_a: int, global_space: bool = true) -> Vector3:
	var point0 := path.curve.sample(idx_a, 0)
	var point1 := point0 + path.curve.sample(idx_a, 1)
	var point2 := path.curve.sample(idx_a, 2)
	var point3 := point2 + path.curve.sample(idx_a, 3)
	var middlepoint := point0.bezier_interpolate(point1, point2, point3, 0.5)
	return middlepoint if global_space else path.to_local(middlepoint)

# Rebuild the spline points only when the spline has changed.
func _rebuild_spline() -> void:
	if not Path3D.curve or Path3D.curve.get_point_position(0) == Vector3.ZERO:
		return
	else:
		_spline_points = []
		for i in range(Path3D.curve.get_point_count()):
			_spline_points.append(Path3D.curve.get_point_position(i))
	# Clear old generated meshes/nodes and rebuild here


# We need to continuously update the point of the spline when moved around.



