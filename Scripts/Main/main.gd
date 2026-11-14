extends Node2D

@export var rook: PackedScene
@export var knight: PackedScene
@export var pawn: PackedScene
@export var bishop: PackedScene

@onready var map_layer = $TileMapLayer
@onready var start_pos = $start_pos
var pixel_position: Vector2
var grid_coordinate: Vector2i

	
func _ready():
	var start_grid_coord = map_layer.local_to_map(start_pos.position)
	var snapped_start_pixel = map_layer.map_to_local(start_grid_coord)
	$Char.start(snapped_start_pixel)
	$Char.show()
	
