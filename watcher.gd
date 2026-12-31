extends CharacterBody3D

var active = 1.47
var standby = 0.38
var standby_2 = 2.12
var HP: int = 20.0
var projectiles


@onready var particles: GPUParticles3D = $Particles
@onready var collision: CollisionShape3D = $Hitbox/Collision





func _ready() -> void:
	collision.disabled = true
	standby_start()
	projectiles = get_tree().get_nodes_in_group("Projectiles")
	for projectile in projectiles:
		projectile.body_entered.connect(take_damage.bind(projectile))



func standby_start():
	collision.disabled = true
	particles.visible = false
	await get_tree().create_timer(standby).timeout
	
	active_start()


func active_start():
	collision.disabled = false
	particles.visible = true
	await get_tree().create_timer(active).timeout
	
	standby_2_start()

func standby_2_start():
	collision.disabled = true
	particles.visible = false
	await get_tree().create_timer(standby_2).timeout
	
	standby_start()

func take_damage(body: Node3D, projectile: Area3D):
	if body == self:
		HP -= projectile.damage
		print("Hit")
	if HP == 0:
		print("Dead")
		queue_free()
