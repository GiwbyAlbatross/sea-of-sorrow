extends TextureButton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(_pressed)

func _pressed() -> void:
	get_parent().visible = false
