class_name Hull
extends Node2D


@export var module_scene = preload("uid://cjgtra88saw87")

var data: HullData:
	set(value_):
		data = value_
		
		init_modules()

var data_to_module: Dictionary


#region init
func _ready() -> void:
	var board_size = (Catalog.BOARD_SIZE * 2  * 0.5 + Vector2.ONE * 0.5) * 64
	position = Vector2(get_parent().size / 2) - (board_size) * scale
	data = HullData.new()

func init_modules() -> void:
	if data == null: return
	Helper.clear_children(%Modules)
	
	for module_data in data.modules:
		add_module(module_data)

func add_module(module_data_: ModuleData) -> void:
	var module = module_scene.instantiate()
	%Modules.add_child(module)
	module.data = module_data_
	data_to_module[module_data_] = module
#endregion


func _input(event) -> void:
	if event is InputEventKey and not event.is_echo() and event.is_pressed():
		match event.keycode:
			KEY_SPACE:
				pass
