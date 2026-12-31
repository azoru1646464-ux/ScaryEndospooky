extends ProgressBar

@export var target: CharacterBody3D
@onready var hp_bar: ProgressBar = $"."



func _ready() -> void:
	target.hp_changed.connect(hp_update)
	hp_update()

func hp_update():
	hp_bar.value = target.HP
