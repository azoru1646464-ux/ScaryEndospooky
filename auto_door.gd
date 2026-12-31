extends Node3D


var toggle:bool = false
var bodies_entered = 0

@onready var anim: AnimationPlayer = $StaticBody3D/AnimationPlayer
@onready var collision: CollisionShape3D = $StaticBody3D/CollisionShape3D

func _ready() -> void:
	collision.disabled = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("Player"):
		anim.play("Open")
		collision.disabled = true
