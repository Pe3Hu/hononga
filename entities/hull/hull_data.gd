class_name HullData
extends RefCounted



var compositions: Array[CompositionData]
var capsules: Array[CapsuleData] = []
var modules: Array[ModuleData] = []

var coord_to_capsule: Dictionary


func _init() -> void:
	load_compositions()
	init_modules()

func load_compositions() -> void:
	var loader = CompositionLoader.new()
	compositions = loader.load_compositions("res://entities/hull/composition/compositions.json")

func init_modules() -> void:
	capsules.clear()
	modules.clear()
	coord_to_capsule.clear()
	if compositions.is_empty(): return
	
	var options: Array = Array(range(compositions.size()))
	options.shuffle()
	options.resize(Catalog.corners.size())
	var twists: Array = Array(range(options.size()))
	twists.shuffle()
	
	for _i in options.size():
		var corner = Catalog.corners[_i] * Catalog.BOARD_SIZE
		
		for allocation in compositions[options[_i]].allocations:
			allocation.twist = twists[_i]
			allocation.corner = corner
			var _module = ModuleData.new(self, allocation.orientation.shape.type, allocation.coords)
	
	#init_neighbours()


#func init_neighbours() -> void:
	#for module in modules:
		#for coord in module.coords:
			#for direction in Catalog.directions:
				#var neighbour_coord = direction + coord
				#
				#if coord_to_capsule.has(neighbour_coord):
					#var capsule = coord_to_capsule[neighbour_coord]
					#var neighbour = capsule.get_superior(type_)
					#
					#if neighbour != module and !module.neighbours.has(neighbour):
						#module.add_neighbour(neighbour)
