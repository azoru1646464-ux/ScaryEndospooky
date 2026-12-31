extends Area3D

@export var damage:int = 18.0
@onready var collision: CollisionShape3D = $Collision



func _ready() -> void:
	collision.disabled = true
