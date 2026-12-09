extends Label

@onready var ogtext: String = text

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if delta == 0.0:
		text = ogtext # shouldn't happen, just a failsafe (also breaks league measurement for one frame which might not even get rendered)
	else:
		text = ogtext % [1.0 / delta, %hornet.position.y / (400000)]
		# uses the Jules Verne definition of League or the French pre-revolutionary definition,
		# assuming the needle is one yard/metre long which is probably not the case but the league
		# is defined differently in every nation in which it was used in the 19th century
		# so we can say that in pharloom one league is approximately 4000 needles
