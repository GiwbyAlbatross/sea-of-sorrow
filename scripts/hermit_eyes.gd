extends Light2D

@export var light_brightness := 1.0
var light_target := 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_parent().body_entered.connect(_open_eyes)
	get_parent().body_exited.connect(_close_eyes)
	_close_eyes()

func _open_eyes(_body: Node2D = null):
	light_target = light_brightness
	$eyes.play(&"opening")
	$eyes_blur.play(&"opening")
	
func _close_eyes(_body: Node2D = null):
	if get_parent().overlaps_body(GameplayGlobals.hornet):
		return
	light_target = 0.0
	$eyes.play(&"closing")
	$eyes_blur.play(&"closing")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	energy = move_toward(energy, light_target, delta)
