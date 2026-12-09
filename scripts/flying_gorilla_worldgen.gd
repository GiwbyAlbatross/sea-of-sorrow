extends Node2D

@export var obstaclesprites: Array[Texture2D]
@export var parentscene = "res://sos-civilised.tscn"
@export var spawn_chance := 0.1
@export var respawn_point := Vector2(1436.0, 254.8)
@export var tilesep := 130.0

var upto := 5 # 

var rng: RandomNumberGenerator
@export var rng_seed := 0

func _ready() -> void:
	rng = RandomNumberGenerator.new()
	if rng_seed != 0:
		rng.seed = rng_seed
	_generate_terrain(32)


func _physics_process(_delta: float) -> void:
	if %hornet.position.y > (upto*tilesep - 1000):
		_generate_terrain()

func _generate_terrain(amount := 16) -> void:
	var x: int
	for i in range(amount):
		if rng.randf() > spawn_chance:
			continue
		x = rng.randi_range(-1, 1)
		var node: FlyingGorillaObstacle2D = preload("res://env-objects/abstract_flying_gorilla_obstacle_2d.tscn").instantiate()
		node.sprite = obstaclesprites[rng.randi() % len(obstaclesprites)]
		node.parent_scene = parentscene
		node.respawn_point = respawn_point
		node.position = Vector2(x*tilesep, i*tilesep+upto*tilesep)
		add_child(node)
	if rng.randf() < %hornet.position.y / (400000):
	#if true: # testing only
		# spawn a/the abyss creature
		var ax := clampf(pow(rng.randf_range(-7.8, 7.8), 3.0), -10.0, 10.0)
		#var ax := rng.randf_range(-10.0, 10.0)
		var node = Sprite2D.new()
		node.position.x = ax*100.0
		node.position.y = rng.randf_range((upto+5)*tilesep, (upto+amount-1)*tilesep)
		node.flip_h = ax < 0
		node.z_as_relative = false
		node.z_index = -200
		node.texture = preload("uid://cw8qdgjp6nbln")
		get_node("../bg").add_child(node)
	upto += amount
