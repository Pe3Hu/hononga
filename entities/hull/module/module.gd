class_name Module
extends TileMapLayer


@export var hull: Hull

var data: ModuleData:
	set(value_):
		data = value_
		apply_cells()


func apply_cells() -> void:
	set_cells_terrain_connect(data.coords, 0, 0, true)
	modulate = Digest.shape_to_color[data.shape]
