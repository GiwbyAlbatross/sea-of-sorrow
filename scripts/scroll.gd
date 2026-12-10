extends Area2D

@onready var text = $text
@onready var label = $Label
@onready var light = $Sprite2D/PointLight2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(_body_entered)
	body_exited.connect(_body_exit) 

func _physics_process(_delta: float) -> void:
	if Input.is_action_pressed("interact") and get_overlapping_bodies().has(GameplayGlobals.hornet):
		text.visible = true
		print("showing text")
		light.energy *= 0.5

func _body_entered(body: CollisionObject2D) -> void:
	if 'dialogue' in body:
		# ie is hornet
		label.visible = true

func _body_exit(body: CollisionObject2D) -> void:
	if 'dialogue' in body:
		# ie is hornet
		label.visible = false
	#	text.visible = false # i like it better without this. It's a little more Brechtian
