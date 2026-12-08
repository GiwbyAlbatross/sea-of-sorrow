extends Node

var hornet_pos := Vector2(0.0, 0.0)
var hornet_hp := 6.0
var hornet_max_hp := 6.0
var hornet: CharacterBody2D
var camera_pos: Vector2

var hornet_should_move := false
var hornet_should_move_to: Vector2

signal run_on_next_load(hornet: Hornet)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
