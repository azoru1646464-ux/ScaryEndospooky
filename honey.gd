extends Area3D


var speed = 100
@export var damage:int = 15.0
@onready var bubble: MeshInstance3D = $Honey
@onready var bee = $NavigationRegion3D/Bee
@onready var ray_cast_3d = $RayCast3D



func _ready() -> void:
	pass

func _process(delta):
	position += transform.basis * Vector3(0, 0, -speed * delta)
	await get_tree().create_timer(3.0).timeout
	
	queue_free()




func _on_bubbler_body_entered(body: Node3D) -> void:
	if body.is_in_group("Player"):
		bubble.visible = false
		print("attack")
		body.HP -= 15.0
		await get_tree().create_timer(1).timeout
		queue_free()
