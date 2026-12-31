extends Node3D

@onready var endo_skeleton: CharacterBody3D = $EndoSkeleton


func _ready() -> void:
	$Fade/AnimationPlayer.play("fade_out")
	endo_skeleton.anim.play("Idle")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
