extends Area2D

var wait_token = 3 
var current_token = 3
var current_grid_pos: Vector2i
var map_layer: TileMapLayer
var player_ref: Node2D

func setup(spawn_grid_pos: Vector2i, map_ref: TileMapLayer, player_node: Node2D): 
	map_layer = map_ref
	current_grid_pos = spawn_grid_pos
	player_ref = player_node 
	
	var snapped_local_pos = map_layer.map_to_local(current_grid_pos)
	global_position = map_layer.to_global(snapped_local_pos)
	
	player_node.move.connect(_on_player_moved)

func _on_player_moved(): 
	current_token -= 1 
	
	if current_token <= 0:
		enemy_move()
		current_token = wait_token 

func enemy_move():
	var player_local_pos = map_layer.to_local(player_ref.global_position)
	var player_grid_pos = map_layer.local_to_map(player_local_pos)
	
	var best_move = current_grid_pos
	var shortest_distance = 9999.0 
	
	# 1. Define the 4 diagonal directions a Bishop can travel
	var diagonal_directions = [
		Vector2i(1, 1),   # Down-Right
		Vector2i(1, -1),  # Up-Right
		Vector2i(-1, 1),  # Down-Left
		Vector2i(-1, -1)  # Up-Left
	]
	
	for dir in diagonal_directions:
		for step in range(1, 8):

			var test_target = current_grid_pos + (dir * step)
			if test_target.x < 0 or test_target.x > 7 or test_target.y < 0 or test_target.y > 7:
				break 
				
			var dist = Vector2(test_target).distance_to(Vector2(player_grid_pos))
			if dist < shortest_distance:
				shortest_distance = dist
				best_move = test_target


	current_grid_pos = best_move
	var snapped_local_pos = map_layer.map_to_local(current_grid_pos)
	global_position = map_layer.to_global(snapped_local_pos)
