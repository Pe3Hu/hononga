extends Node


var rng = RandomNumberGenerator.new()


func _ready():
	rng.randomize()

func clear_children(parent_: Node) -> void:
	while parent_.get_child_count() > 0:
		var child = parent_.get_child(0)
		parent_.remove_child(child)
		child.queue_free()

func get_random_key(dict_: Dictionary):
	if dict_.is_empty():
		push_error("empty dictionary in get_random_key")
		return null
	
	var keys = dict_.keys()
	var total := 0.0
	
	for key in keys:
		total += dict_[key]
	
	if total <= 0:
		return null
	
	var r := rng.randf() * total
	var cumulative := 0.0
	
	for key in keys:
		cumulative += dict_[key]
		if r < cumulative:
			return key
	
	push_error("random selection failed")

func apply_flip(coord_: Vector2i, is_flipped_: bool) -> Vector2i:
	if not is_flipped_: return coord_
	return Vector2i(-coord_.x, coord_.y)

func apply_twist(coord_: Vector2i, twist_: int) -> Vector2i:
	if twist_ == 0: return coord_
	var angle = PI / 2 * twist_
	var rotated_coord = Vector2(coord_).rotated(angle).round()
	return Vector2i(rotated_coord)

func apply_acnhor_twist(coord_: Vector2i, twist_: int) -> Vector2i:
	if twist_ == 0: return coord_
	var a = Vector2i(coord_)
	var b = Vector2i(coord_)
	
	for _i in twist_:
		b = Vector2i(Catalog.BOARD_SIZE.y - 1 - a.y, a.x)
		a = Vector2i(b)
	
	return b
