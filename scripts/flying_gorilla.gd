extends CharacterBody2D


@export var DOWN_SPEED := 450.54

var __magic_is_hornet__ = true

func _physics_process(_delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	position.x = direction * 100.0

	velocity.y = DOWN_SPEED + log(max(1, position.y))*20.2

	move_and_slide()
