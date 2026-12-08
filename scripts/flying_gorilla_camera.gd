extends Camera2D

func _process(delta: float) -> void:
	global_position.x *= (1.0 - delta * 30.0)
