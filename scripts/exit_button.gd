extends TextureButton

@onready var tree = get_tree()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(_pressed)

func _pressed() -> void:
	tree.change_scene_to_file("res://menu.tscn")
