extends TileMapLayer

# 5 x 5 tilemaplayer, with generation

const x_range : int = 20
const y_range : int = 5
var alpha : float = 0.5
var beta : float = 2.0

func _ready() -> void:
	pass
	
func noise(x : float):
	return sin(2 * x * alpha) + sin(PI * x * beta)

func spawn_ground(position_x : float):
	for i in range(0, x_range):
		var y_height = int(noise(i + position_x) * y_range)
		for j in range(y_range + 2, y_height, -1):
			if (j == y_height+1):
				set_cell(Vector2i(i, j), 0, Vector2i(0, 6))
			else:
				set_cell(Vector2i(i, j), 0, Vector2i(0, 7))
