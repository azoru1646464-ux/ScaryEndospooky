extends CharacterBody3D

@onready var animation_player: AnimationPlayer = $Fruity/AnimationPlayer
var player = null

const SPEED = 18.5
@export var player_path : NodePath

@onready var nav = $NavigationAgent3D

func _ready() -> void:
	player = get_node(player_path)

func _physics_process(delta: float) -> void:
	velocity = Vector3.ZERO
	
	nav.set_target_position(player.global_position)
	var next_nav_point = nav.get_next_path_position()
	velocity = (next_nav_point - global_position).normalized() * SPEED	
	
	
	move_and_slide()
