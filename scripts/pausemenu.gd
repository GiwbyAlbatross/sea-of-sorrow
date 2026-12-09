extends ColorRect


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		visible = !visible
	Engine.time_scale = 0.0 if visible else 1.0
