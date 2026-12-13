extends Area3D

@onready var anim: AnimationPlayer = $AnimationPlayer
@onready var spring_sound: AudioStreamPlayer3D = $Spring_sound



func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("Player"):
		body.velocity.y = 0
		anim.play("Hit")
		spring_sound.play()
		await get_tree().create_timer(.05).timeout

		body.velocity.y += 45.0
		body.velocity.z += 20.0
