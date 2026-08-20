extends Node




const letters = ["f", "i", "l", "n", "p", "t", "u", "v", "w", "x", "y", "z"]

const shapes = [
	Bozo.Shape.F,
	Bozo.Shape.I,
	Bozo.Shape.L,
	Bozo.Shape.N,
	Bozo.Shape.P,
	Bozo.Shape.T,
	Bozo.Shape.U,
	Bozo.Shape.V,
	Bozo.Shape.W,
	Bozo.Shape.X,
	Bozo.Shape.Y,
	Bozo.Shape.Z
]

const BOARD_SIZE = Vector2i(8, 8)

var corners = [
	Vector2i(0, 0),
	Vector2i(1, 0),
	Vector2i(1, 1),
	Vector2i(0, 1),
]

const directions = [
	Vector2i.UP,
	Vector2i.RIGHT,
	Vector2i.DOWN,
	Vector2i.LEFT,
]

const CAPSULE_SIZE: Vector2 = Vector2(48, 48)
const HULL_SIZE: Vector2i = BOARD_SIZE * 2
