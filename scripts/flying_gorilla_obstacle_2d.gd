class_name FlyingGorillaObstacle2D
extends Area2D

@export var sprite: Texture2D
@export var parent_scene := 'res://sos-civilised.tscn'
@export var respawn_point: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Sprite2D.texture = sprite
	body_entered.connect(_murder)

func _murder(body: CollisionObject2D) -> void:
	if '__magic_is_hornet__' in body:
		body.get_node('Camera2D/vignette').visible = true
		# do murder
		GameplayGlobals.hornet_should_move = true
		GameplayGlobals.hornet_should_move_to = respawn_point
		GameplayGlobals.hornet_hp -= 1 # no dmg function carp on this as there is no active `Hornet`
		get_tree().change_scene_to_file(parent_scene)
		var func_ = func (hornet: Hornet):
			hornet.get_node('voice').play_by_name(&'die', 0.0, 0.01, 1.0, true)
			for conn in GameplayGlobals.run_on_next_load.get_connections():
				GameplayGlobals.run_on_next_load.disconnect(conn['callable']) # okay so this is really janky and it means this can only be used once per transition
		GameplayGlobals.run_on_next_load.connect(
			func_
		)

func _in_new_scene(hornet: Hornet) -> void:
	print("running from new scene")
	var snd: SoundManager = hornet.get_node("voice")
	snd.play_by_name(&'die', 0.0, 0.01, 1.0, true)
