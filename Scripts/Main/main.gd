extends Node2D

@export var rook: PackedScene
@export var knight: PackedScene
@export var pawn: PackedScene
@export var bishop: PackedScene
@export var king: PackedScene
@onready var map_layer = $TileMapLayer
@onready var start_pos = $start_pos

var pixel_position: Vector2
var grid_coordinate: Vector2i



	
func _ready():
	var start_grid_coord = map_layer.local_to_map(start_pos.position)
	var snapped_start_pixel = map_layer.map_to_local(start_grid_coord)
	$Char.start(snapped_start_pixel)
	$Char.show()
	spawn_rook(Vector2i(6, 2))
	spawn_knight(Vector2i(2, 6))
	spawn_bishop(Vector2i(4, 4))
func spawn_rook(spawn_coords: Vector2i):
	var new_rook = rook.instantiate()
	
	add_child(new_rook)
	new_rook.setup(spawn_coords, map_layer, $Char)
	
func spawn_knight(spawn_coords: Vector2i):
	var new_knight = knight.instantiate()
	add_child(new_knight)
	new_knight.setup(spawn_coords, map_layer, $Char)

func spawn_bishop(spawn_coords: Vector2i):
	var new_bishop = bishop.instantiate()
	add_child(new_bishop)
	new_bishop.setup(spawn_coords, map_layer, $Char)
