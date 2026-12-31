extends Node3D


var speed = 100
@export var damage: int = 10.0
@onready var bubble: MeshInstance3D = $Bubbler/Bubble
@onready var ray_cast_3d: RayCast3D = $Raycasts/RayCast3D
@onready var particles: GPUParticles3D = $GPUParticles3D
@onready var ray_casts = $Raycasts.get_children()
@onready var area = $Bubbler


func _ready() -> void:
	particles.emitting = false

func _process(delta):
	position += transform.basis * Vector3(0, 0, -speed * delta)
	await get_tree().create_timer(3.0).timeout
	
	queue_free()




func _on_bubbler_body_entered(body: Node3D) -> void:
	if body.is_in_group("Enemies") or body.is_in_group("Other"):
		bubble.visible = false
		particles.emitting = true
		await get_tree().create_timer(1).timeout
		queue_free()
