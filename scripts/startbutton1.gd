extends BaseButton

@onready var title = %Title
@onready var selectsave = %areasave

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(_on_press)

func _on_press() -> void:
	title.visible = false
	selectsave.visible = true
