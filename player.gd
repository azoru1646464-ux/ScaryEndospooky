extends CharacterBody3D

#Velocidade
const MIN_SPEED = 0.0
const MAX_GROUND_SPEED = 25.0
var speed = 15.0
var acceleration = 5.0
var decceleration = 30.0
var air_speed = 4.5
@onready var speed_counter: Label = $Hud/SpeedCounter/Panel/Speed
var direction = Vector3.ZERO

@onready var collision: CollisionShape3D = $Collision



#Flight
const FLY_SPEED = 250
const HORIZONTAL_MODEL_DEGREE = 75

var flying:bool = false
var can_fly:bool = false
@onready var fly_cd: Timer = $CDS/FlyCd
@onready var dash: Sprite2D = $Hud/CDbar/Dash
@onready var anim_fly: AnimationPlayer = $Hud/CDbar/AnimationPlayer
@onready var slam_cd: Timer = $CDS/SlamCd
@onready var anim_slam: AnimationPlayer = $Hud/CDbar2/AnimationPlayer2
var can_slam:bool = false
@onready var dash_sound: AudioStreamPlayer3D = $Dash

#Slide
var slide_timer = 0.0
var slide_timer_max = 1.0
var is_sliding:bool = false
var slide_vector = Vector2.ZERO
var slide_speed = 20.0
var slide_depth = -0.5
var stand_depth = +0.6

#HP
signal hp_changed()
@export var HP: int = 100.0 :
	set(value):
		HP = value
var damage_areas
@onready var damage: AudioStreamPlayer3D = $Damage




const JUMP_VELOCITY = 10.0
@onready var jumping_sound: AudioStreamPlayer3D = $JumpingSound


#camera
@onready var head = $Head
@onready var camera = $Head/Camera
var sens = 0.01
@onready var body = $Fruity
@onready var anim: AnimationPlayer = $Fruity/AnimationPlayer
const BOB_FREQ = 2.0
const BOB_AMP = 0.05
var t_bob = 0.0
@export var flashlight: SpotLight3D
var battery = 100
@onready var light = $Head/Camera/FlashLight/Light

#Grapple
@onready var grapple_cast: RayCast3D = $Head/Camera/GrappleCast
var grappling:bool = false
var hookpoint = Vector3()
var hook_point_get:bool = false
@onready var head_test: RayCast3D = $HeadTest
var grapple_larp: int = 2.5
@export var rope: Node3D
@onready var grapple_cd: Timer = $CDS/GrappleCd
var can_grapple:bool = false
@onready var anim_grapple: AnimationPlayer = $Hud/CDbar3/AnimationPlayer3
@onready var grapple_sound: AudioStreamPlayer3D = $Head/Camera/Grapple_sound
var grapple_mesh = load("res://Scenes/grapple.tscn")
var instance2



#Shoot
@onready var shoot_ray: RayCast3D = $Head/Camera/BubbleSpawnPoint/RayCast3D
var shoot_cd_active:bool = false
@onready var shooting_sound: AudioStreamPlayer3D = $"Shooting sound"


var bubble = load("res://Scenes/bubbler.tscn")
var instance 

func grapple():
	if Input.is_action_just_pressed("grapple") and can_grapple:
		if grapple_cast.is_colliding():
			if not grappling:
				grappling = true
				update_rope()
	if grappling:
		velocity.y = 0
		if not hook_point_get:
			hookpoint = grapple_cast.get_collision_point() + Vector3(0, 3,0)
			hook_point_get = true
		if hookpoint.distance_to(transform.origin) > 1:
			if hook_point_get:
				instance2 = grapple_mesh.instantiate()
				instance2.position =  shoot_ray.global_position
				instance2.transform.basis = shoot_ray.global_transform.basis
				get_parent().add_child(instance2)
				grapple_sound.play(4)
				grapple_cd.start()
				can_grapple = false
				anim_grapple.play("Cd3")
				transform.origin = lerp(transform.origin, hookpoint, 0.075)
				await get_tree().create_timer(1.0).timeout
				grappling = false
				hookpoint = null
				hook_point_get = false
				await get_tree().create_timer(0.01)
		else:
			grappling = false
			hook_point_get = false
	if head_test.is_colliding():
		grappling = false
		hookpoint = null
		hook_point_get = false
		global_translate(Vector3(0,-1,0))



func _ready():
	slide_timer = slide_timer_max
	can_fly = true
	can_slam = true
	can_grapple = true
	dash.visible = true
	#Prender mouse
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	camera.current = true

	flashlight.visible = false
	light.enabled = false

	damage_areas = get_tree().get_nodes_in_group("Damage")
	for damage_area in damage_areas:
		damage_area.body_entered.connect(take_damage.bind(damage_area))
	anim.play("Idle")

func _input(event):
	if event is InputEventMouseMotion:
		head.rotate_y(-event.relative.x * sens)
		camera.rotate_x(-event.relative.y * sens)
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-40), deg_to_rad(60))

func _physics_process(delta: float) -> void:
	
	sliding()
	
	var input_dir := Input.get_vector("left", "right", "forward", "backward")



	if Input.is_action_just_pressed("crouch") and input_dir != Vector2.ZERO and can_slam == true:
		is_sliding = true
		slide_timer = slide_timer_max
		slide_vector = input_dir
		slam_cd.start()
		anim_slam.play("Cd2")


	if Input.is_action_just_pressed("grapple") and grappling:
		grapple_larp = .75
	
	if Input.is_action_just_pressed("stuck_help"):
		velocity.y = 0
		velocity.x = 0
		velocity.z = 0
		grappling = false
		hookpoint = null
		hook_point_get = false
		await get_tree().create_timer(0.1)
		velocity.y -= 10.0
		velocity.z = -10
		velocity.x = -10
	
	grapple()
#Tiro
	if Input.is_action_just_pressed("shoot") and shoot_cd_active == false:
		instance = bubble.instantiate()
		shooting_sound.play()
		instance.position =  shoot_ray.global_position
		instance.transform.basis = shoot_ray.global_transform.basis
		get_parent().add_child(instance)
		shoot_cd_active = true
		await get_tree().create_timer(0.25).timeout
		
		shoot_cd_active = false

#speedcounter
	$Hud/SpeedCounter/Panel/Speed.text = "%.0f" % (floor(speed * 50.0) / 50.0)
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	
	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor() and !is_sliding:
		jumping_sound.play(2)
		velocity.y = JUMP_VELOCITY
		anim.play("Jumping")

	
	direction = lerp(direction,(head.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized(),delta * 2)
	
	
	if Input.is_action_just_pressed("fly") and can_fly and !is_on_floor():
		velocity.z = 0
		await get_tree().create_timer(0.05).timeout
		velocity.z = direction.z * 75
		velocity.x = direction.x * 75
		velocity.y = 10.0
		flying = true
		camera.shake_rot(.25, .2)
		jumping_sound.play(-1)
		await get_tree().create_timer(.25).timeout
		anim_fly.play("Cd")
		fly_cd.start()

		flying = false
		can_fly = false
	
	
	if is_sliding:
		direction = (head.transform.basis * Vector3(slide_vector.x,0,slide_vector.y)).normalized()

	if is_on_floor():
		if direction:
			
			velocity.x = direction.x * speed
			velocity.z = direction.z * speed
			
			if is_sliding:
				velocity.x = direction.x * slide_timer * slide_speed
				velocity.z = direction.z * slide_timer * slide_speed
				t_bob = 0.0
			
			#Passos
			t_bob += delta * velocity.length() * float(is_on_floor())
			camera.transform.origin = _headbob(t_bob)
			
		else:
			
			velocity.x = lerp(velocity.x, direction.x * 0, delta * 7.0)
			velocity.z = lerp(velocity.z, direction.z * 0, delta * 7.0)
			
			
	else:
		velocity.x = lerp(velocity.x, direction.x * speed, delta * 3.0)
		velocity.z = lerp(velocity.z, direction.z * speed, delta * 3.0)
		



	
	move_and_slide()


func take_damage(body: Node3D, damage_area: Area3D):
	if body == self and HP > 1:
		HP -= damage_area.damage
		damage.play()
		hp_changed.emit()

		velocity.z = 0
		velocity.x = 0
		velocity.y = 0
		await get_tree().create_timer(0.05).timeout
		velocity.x -= 35
		velocity.y += 15.0
		speed = 0
		await get_tree().create_timer(0.1).timeout
		speed = 20.0
		if "shake_rot" in camera:
			camera.shake_rot(.75, .25)
	if HP < 0 or HP == 0:
		get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")


func _headbob(time) -> Vector3:
	var pos = Vector3.ZERO
	pos.y = sin(time * BOB_FREQ) * BOB_AMP
	pos.x = cos(time * BOB_FREQ /2) * BOB_AMP
	return pos

func update_rope():
	if !grappling:
		rope.visible = false
		return
	
	if hook_point_get:
		rope.visible = true
		hook_point_get = true
		var dist = head.global_position.distance_to(hookpoint)
	
		rope.look_at(hookpoint)
		rope.scale = Vector3(1, 1, dist)

func glide(delta:float) -> void:
	pass
	if Input.is_action_just_released("jump"):
		glide_stop()

func glide_stop():
	pass


func _start_flying():
	
	
	global_position.y += 1

func sliding():
	if is_sliding == true and can_slam:
		head.position.y = slide_depth
		collision.shape.height = 1.5
		collision.position.y = -0.34
		await get_tree().create_timer(1.0).timeout
		collision.shape.height = 2.0
		collision.position.y += 0.0
		is_sliding = false
		head.position.y = +0.6



func _on_fly_cd_timeout() -> void:
	can_fly = true


func _on_slam_cd_timeout() -> void:
	can_slam = true


func _on_grapple_cd_timeout() -> void:
	can_grapple = true
