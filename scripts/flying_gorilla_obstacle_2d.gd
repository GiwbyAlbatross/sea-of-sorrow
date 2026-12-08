class_name FlyingGorillaObstacle2D
extends Area2D

@export var sprite: Texture2D
@export var parent_scene := 'res://sos-civilised.tscn'

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Sprite2D.texture = sprite
	body_entered.connect(_murder)

func _murder(body: CollisionObject2D) -> void:
	if '__magic_is_hornet__' in body:
		# do murder
		get_tree().change_scene_to_file(parent_scene)
		GameplayGlobals.run_on_next_load.connect(func (hornet: Hornet): hornet.get_node('voice').play_by_name(&'die', 0.0, 0.01, 1.0, true))

func _in_new_scene(hornet: Hornet) -> void:
	print("running from new scene")
	var snd: SoundManager = hornet.get_node("voice")
	snd.play_by_name(&'die', 0.0, 0.01, 1.0, true)
