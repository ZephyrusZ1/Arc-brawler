extends Area2D

var current_grid_pos: Vector2i
const tile_size: Vector2 = Vector2(16, 16)
@onready var map_layer = $"../TileMapLayer"

signal move


func _ready() -> void:
	hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var local_start_pos = map_layer.to_local(global_position)
	current_grid_pos = map_layer.local_to_map(local_start_pos)


func start(pos):
	position = pos
	


func _unhandled_input(event):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var mouse_pos = get_global_mouse_position()
		var local_mouse_pos = map_layer.to_local(mouse_pos)
		var clicked_grid = map_layer.local_to_map(local_mouse_pos)
		if clicked_grid.x < 0 or clicked_grid.x > 7 or clicked_grid.y < 0 or clicked_grid.y > 7:
			return 
		var distance_x = abs(clicked_grid.x - current_grid_pos.x)
		var distance_y = abs(clicked_grid.y - current_grid_pos.y)
		if distance_x <= 1 and distance_y <= 1:
			current_grid_pos = clicked_grid
			var snapped_local_pos = map_layer.map_to_local(current_grid_pos)
			global_position = map_layer.to_global(snapped_local_pos)
			move.emit()
			
