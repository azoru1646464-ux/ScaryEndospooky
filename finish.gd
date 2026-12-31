extends Area3D

@onready var fade: ColorRect = $"../../ColorRect"

func _on_body_entered(body: CharacterBody3D) -> void:
	if body.is_in_group("Player"):
		$"../../ColorRect/AnimationPlayer".play("fade_in")
		await get_tree().create_timer(1).timeout
		print("Collide")
		
		get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
