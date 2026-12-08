extends Node2D

@export var target_scene: PackedScene = preload("res://chudling.tscn")
@export var target_transform: Transform2D
@export var spawn_rate := 0.01 # MULTIPLIED BY 0.1
@export var spawn_box := Vector2(1000, 50)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if randf() > spawn_rate*0.1:
		return
	var newchud: Node2D = target_scene.instantiate()
	newchud.transform = target_transform
	newchud.position = Vector2(randf(), randf()) * spawn_box
	add_child(newchud)
	print("spawning new lifechud at ", newchud.global_position)
