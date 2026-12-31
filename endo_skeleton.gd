extends CharacterBody3D

@onready var anim = $AnimationPlayer
var ready_to_move = false 
var speed = 15.5
var caught = false
var distance: float

@onready var jumpscare_sound = $JumpScareSound


@export var Death_Scene: String  
@onready var player = get_tree().get_first_node_in_group("Player")

func _ready(): # when the monster is ready:
	ready_to_move = true
	$SpotLight3D.visible = false
	
func _physics_process(delta: float) -> void:
	if visible:
		if not is_on_floor():
			velocity += get_gravity() * delta

		if player:
			$NavigationAgent3D.target_position = player.global_transform.origin 

			var current_location = global_transform.origin
			var next_location = $NavigationAgent3D.get_next_path_position()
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
			
				anim.play("JumpScare2")
				$Jumpscare_camera.current = true 
				jumpscare_sound.play()
				$Jumpscare_camera/AnimationJumpscare.play("Jumpscare")
				$SpotLight3D.visible = true
				await get_tree().create_timer(1.0, false).timeout
				get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")

				
			if ready_to_move==true and !$Jumpscare_camera.current:
				anim.play("Chasing")
				move_and_slide() 
