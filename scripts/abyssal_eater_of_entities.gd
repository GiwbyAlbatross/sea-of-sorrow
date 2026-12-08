extends AnimatedSprite2D

@onready var area: Area2D = $Area2D
@export var animation_name := &"abyss_tendrils_mild_eye"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	area.body_entered.connect(_eat)

func _eat(body: CollisionObject2D):
	if !is_playing():
		play(animation_name)
	if 'dmg' in body:
		body.dmg.emit(2.0)
