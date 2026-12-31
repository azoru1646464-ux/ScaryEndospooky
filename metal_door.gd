extends Node3D

var open_door:bool = false
@onready var anim: AnimationPlayer = $Metadoors/Door/AnimationPlayer



func _ready() -> void:
	open_door = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if open_door == true:
		pass


func _on_button_area_entered(area: Area3D) -> void:
	if area.is_in_group("Projectiles"):
		open_door = true
		anim.play("Open")
		print("hit")
