extends CharacterBody3D

var HP = 25.0

enum {
	IDLE,
	ALERT,
}

var state = IDLE

var target

var damaged:bool = false

const TURN_SPEED = 15

@onready var ray: RayCast3D = $RayCast3D
@onready var light: OmniLight3D = $OmniLight3D
@onready var eyes: Node3D = $Eyes
@onready var shoot_timer: Timer = $ShootTimer
@onready var spot_light: SpotLight3D = $SpotLight3D
var shooting:bool = false
var instance
var honey = load("res://Scenes/honey.tscn")
@onready var nav_agent: NavigationAgent3D = $NavigationAgent3D



func _ready() -> void:
	light.visible = false
	spot_light.visible = false


func _on_sight_body_entered(body: Node3D) -> void:
	if body.is_in_group("Player"):
		state = ALERT
		target = body
		shoot_timer.start()

func _on_sight_body_exited(body: Node3D) -> void:
	state = IDLE
	shoot_timer.stop()
	ready_to_move = true
	$SpotLight3D.visible = false

func _process(delta):
		
	match state:
		IDLE:
			light.visible = false
			spot_light.visible = false
			shooting = false
		ALERT:
			light.visible = true
			spot_light.visible = true
			eyes.look_at(target.global_transform.origin,Vector3.UP)
			rotate_y(deg_to_rad(eyes.rotation.y * TURN_SPEED))
			move(delta)

@onready var anim = $AnimationPlayer
var ready_to_move = false 
var speed = 15.5
var caught = false
var distance: float

@onready var jumpscare_sound = $JumpScareSound


@export var Death_Scene: String  
@onready var player = get_tree().get_first_node_in_group("Player")

func move(delta):
	if visible:
		if not is_on_floor():
			velocity += get_gravity() * delta

		if player:
			nav_agent.target_position = player.global_transform.origin 

			var current_location = global_transform.origin
			var next_location = nav_agent.get_next_path_position()
			var new_velocity = (next_location - current_location).normalized() * speed
			velocity = velocity.move_toward(new_velocity, 0.5)

			var look_dir = atan2(-velocity.x, -velocity.z)
			rotation.y = look_dir

			if player.light.is_colliding() and player.light.enabled == true:
				ready_to_move = false
			else:
				ready_to_move = true

			if ready_to_move == false and !$Jumpscare_camera.current:
				anim.play("Idle")

			distance = player.global_transform.origin.distance_to(global_transform.origin)
			if distance <= 2.0 and not caught and player.visible == true and !player.light.is_colliding():
				player.visible = false
				ready_to_move= false
				caught = true
			
				$Jumpscare_camera.current = true 
				jumpscare_sound.play()
				$Jumpscare_camera/AnimationJumpScare.play("Jumpscare")
				await get_tree().create_timer(.5).timeout
				player.HP -= 50.0
				$Jumpscare_camera.current = false
				caught = false
				state = IDLE




func _on_shoot_timer_timeout() -> void:
	if ray.is_colliding():
		var hit = ray.get_collider()
		if hit.is_in_group("Player") and shooting == false:
			global_position -= target.global_position
