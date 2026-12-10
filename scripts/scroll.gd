extends Area2D

@onready var text = $text

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	#body_exited.connect(_body_exit) # like it better without this. It's a little more Brechtian

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("interact") and get_overlapping_bodies().has(GameplayGlobals.hornet):
		text.visible = true
		print("showing text")

func _body_exit(body: CollisionObject2D) -> void:
	if 'dialogue' in body:
		# ie is hornet
		text.visible = false
		print("hiding text")
