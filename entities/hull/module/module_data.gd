class_name ModuleData
extends RefCounted


var hull: HullData
var shape: Bozo.Shape
var coords: Array[Vector2i]

var capsules: Array[CapsuleData]
var neighbours: Array[ModuleData]



func _init(hull_: HullData, shape_: Bozo.Shape, coords_: Array[Vector2i]) -> void:
	hull = hull_
	shape = shape_
	coords = coords_.duplicate()
	
	hull.modules.append(self)
	
	init_capsules()

func init_capsules() -> void:
	for coord in coords:
		var _capsule = CapsuleData.new(self, coord)
