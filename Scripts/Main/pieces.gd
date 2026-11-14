extends Node2D
class_name ChessPiece


@export var is_player: bool = false 


var grid_position: Vector2i 


func get_valid_moves(board_state: Dictionary) -> Array[Vector2i]:
	return []
