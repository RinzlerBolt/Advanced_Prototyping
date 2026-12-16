extends Path3D

# Hypothesis: Whenever the spline road is changed due to a powerplay, we need to update the spline points. Otherwise, the AI will drive on the old spline points.
# Theory: Spline routes are held by an array of Vector3 points. A major powerplay that changes the road will update the spline points depending on the powerplay's ID data.
# Theory Continued: Major powerplays can cause the most disruption to the road, so we need to update the spline points for the AI. Otherwise implement observational patterns for the AI.
# Note: Observational patterns for the AI will be implemented using a pathfinding algorithm
# Concept: RoadSpline is a node that holds a spline and a list of points. The spline is used to define the road, and the points are used to define the road's width.
# Plan: When using the spline to grab parts for the PowerPlay, we are going to space them on points in the spline, by defining new points in the codebase.

const powerplay := preload("res://PowerPlay.gd")
var powerplays: Array[powerplay] = [] # Create a new instance of the PowerPlay class for the powerplay

class Point: 
	var position: Vector3

@export var spline: Path3D

@export var _splinePoints: Array[Vector3] = [Vector3.ZERO, Vector3.ZERO, Vector3.ZERO]:
	set(value):
		_splinePoints = value
		_rebuild_spline()
		get_parent()._rebuild_spline()

@export var road_width: float = 10.0
var spline_length: float = 0.0

@export var spacing: float = 2.0:
	set(value):
		spacing = max(0.1, value)
		_rebuild_spline()

func _ready() -> void:
	if Engine.is_editor_hint():
		curve_changed.connect(_rebuild_spline)

func _process(delta: float) -> void:
	if Engine.is_editor_hint():
		# If the spline addresses do not match, then update the spline points.
		if spline.global_position != _splinePoints[0]:
			_rebuild_spline()
		else:
			pass

func _Add_PowerPlay_Point(powerplay: powerplay, powerplayID: int = 0) -> void:
	# We add a new point on the spline. Thankfully, between the splines they are measured between 0 and 1, so finding the correct point is easy.
	var newPoint = spline.get_point_position(powerplayID)
	newPoint.x += powerplay.position.x
	newPoint.y += powerplay.position.y
	newPoint.z += powerplay.position.z
	_splinePoints.append(newPoint)
	_rebuild_spline()

func _Remove_PowerPlay_Point(powerplayID: int = 0) -> void:
	_splinePoints.remove_at(powerplayID)
	_rebuild_spline()

func get_bezier_segment(path: Path3D, idx_a: int, global_space: bool = true) -> Vector3:
	var curve := path.curve
	var point0 := curve.get_point_position(idx_a)
	var point1 := point0 + curve.get_point_out(idx_a)
	var point2 := curve.get_point_in(idx_a + 1)
	var point3 := point2 + curve.get_point_out(idx_a + 1)
	var middlepoint := point0.bezier_interpolate(point1, point2, point3, 0.5)
	return path.to_local(middlepoint) if global_space else middlepoint

# Rebuild the spline points only when the spline has changed.
func _rebuild_spline() -> void:
	if not spline or spline.get_point_count() < 2:
		return
	else:
		_splinePoints = []
		for i in range(spline.get_point_count()):
			_splinePoints.append(spline.get_point_position(i))
	# Clear old generated meshes/nodes and rebuild here


# We need to continuously update the point of the spline when moved around.



