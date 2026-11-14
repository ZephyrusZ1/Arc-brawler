extends Marker2D


@onready var map_layer = $"../TileMapLayer"
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var mouse_pos = get_global_mouse_position()
	var grid = map_layer.local_to_map(mouse_pos)
	grid.x = clamp(grid.x, 0, 7)
	grid.y = clamp(grid.y, 0, 7)
	var snapping = map_layer.map_to_local(grid)
	global_position = snapping
