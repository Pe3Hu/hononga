class_name CapsuleData
extends RefCounted


var module: ModuleData
var coord: Vector2i
var ring: int

var neighbours: Array[CapsuleData]
var direction_to_capsule: Dictionary



func _init(module_: ModuleData,  coord_: Vector2) -> void:
	module = module_
	coord = coord_
	
	module.capsules.append(self)
	module.hull.capsules.append(self)
	module.hull.coord_to_capsule[coord] = self

#func add_neighbour(neighbour_: DomainData) -> void:
	#neighbours.append(neighbour_)
	#neighbour_.neighbours.append(self)
	#
	#if type == Bozo.Domain.FIEFDOM:
		#var direction = neighbour_.coords.front() - coords.front()
		#direction_to_fiefdom[direction] = neighbour_
		#neighbour_.direction_to_fiefdom[-direction] = self
