extends Area3D

@export var damage:int = 20
var active = 1.47
var standby = 0.38
var standby_2 = 2.12
@onready var anim = $AnimationPlayer
@onready var collision: CollisionShape3D = $Collision



func _ready() -> void:
	collision.disabled = true
	standby_start()







func standby_start():
	collision.disabled = true
	anim.play("Surge")
	await get_tree().create_timer(standby).timeout
	
	active_start()


func active_start():
	collision.disabled = false
	await get_tree().create_timer(active).timeout
	
	standby_2_start()

func standby_2_start():
	collision.disabled = true
	await get_tree().create_timer(standby_2).timeout
	
	standby_start()
