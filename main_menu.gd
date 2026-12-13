extends Control

@onready var anim: AnimationPlayer = $"../../Camera3D/AnimationPlayer"
@onready var light: OmniLight3D = $"../../Cell2/OmniLight3D"
@onready var button_manager: Control = $"."
@onready var press_left_mouse_button: Label = $"../Press LeftMouseButton"
var button_type = null
@onready var camera: Camera3D = $"../../Camera3D"
var no_click:bool = false
@onready var click_sound: AudioStreamPlayer3D = $"../Click"


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	anim.play("Static")
	light.visible = true
	light_bulb()
	camera.current = true

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("shoot") and !button_manager.visible and !no_click and !$"../Level Select".visible:
		anim.play("menu")
		click_sound.play()
		await get_tree().create_timer(1.2).timeout
		
		button_manager.visible = true
		press_left_mouse_button.visible = false
func _on_start_pressed() -> void:
	$"../Level Select".visible = true
	click_sound.play()
	button_manager.visible = false




func _on_options_pressed() -> void:
	button_type = "options"


func _on_quit_pressed() -> void:
	get_tree().quit()


func light_bulb():
	light.visible = true
	await get_tree().create_timer(3.5).timeout
	
	light.visible = false
	await get_tree().create_timer(.15).timeout
	light.visible = true
	await get_tree().create_timer(.15).timeout
	light.visible = false
	await get_tree().create_timer(.15).timeout
	light.visible = true
	await get_tree().create_timer(.15).timeout
	light.visible = false
	await get_tree().create_timer(.15).timeout
	light.visible = true
	await get_tree().create_timer(.15).timeout
	light.visible = false
	await get_tree().create_timer(.15).timeout
	light.visible = true
	await get_tree().create_timer(.15).timeout
	light.visible = false
	await get_tree().create_timer(.15).timeout
	light.visible = true
	await get_tree().create_timer(.15).timeout
	light.visible = false
	await get_tree().create_timer(.15).timeout
	light.visible = true
	await get_tree().create_timer(.15).timeout
	light.visible = false
	await get_tree().create_timer(.15).timeout
	light.visible = true

	light_bulb()


#func _on_fade_time_timeout() -> void:
	#if button_type == "start":
		#get_tree().change_scene_to_file("res://Scenes/tutorial.tscn")
		#camera.current = false
	#
	#elif button_type == "options":
		#pass
		#
	#
