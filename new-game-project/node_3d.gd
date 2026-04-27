extends Node3D
var player_scene = preload("res://node_3d.gd")
@onready var spawn_point = $Marker3D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
func spawn_player():
	var player = player_scene.instantiate()
	player.global_position = spawn_point.global_position
	add_child(player)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
