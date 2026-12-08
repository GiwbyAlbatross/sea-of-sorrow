extends BaseButton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(_quit)

func _quit() -> void:
	#get_node('/root').queue_free() # from memory, this works... # edit: never mind
	get_tree().quit() # but this works fine
