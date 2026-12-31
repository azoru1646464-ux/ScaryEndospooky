extends Control

@onready var anim: AnimationPlayer = $"../../Camera3D/AnimationPlayer"
@onready var light: OmniLight3D = $"../../Cell2/OmniLight3D"
@onready var button_manager: Control = $"."
@onready var press_left_mouse_button: Label = $"../Press LeftMouseButton"
var button_type = null
@onready var camera: Camera3D = $"../../Camera3D"
var no_click:bool = false
@onready var click_sound: AudioStreamPlayer3D = $"../Click"



func _physics_process(delta: float) -> void:
	pass





func _on_fade_time_timeout() -> void:
	if button_type == "tutorial":
		get_tree().change_scene_to_file("res://Scenes/tutorial.tscn")
		camera.current = false
	
	elif button_type == "stage1":
		get_tree().change_scene_to_file("res://Scenes/map_1.tscn")
		camera.current = false
	elif button_type == "stage2":
		pass
		#get_tree().change_scene_to_file("res://Scenes/map_1.tscn")
		#camera.current = false
	#


func _on_tutorial_pressed() -> void:
	button_type = "tutorial"
	click_sound.play()
	$"../../Fade".show()
	$"../../Fade/fade_time".start()
	$"../../Fade/AnimationPlayer".play("fade_in")
	visible = false
	no_click = true


func _on_stage_1_pressed() -> void:
	button_type = "stage1"
	click_sound.play()
	$"../../Fade".show()
	$"../../Fade/fade_time".start()
	$"../../Fade/AnimationPlayer".play("fade_in")
	visible = false
	no_click = true


func _on_stage_2_pressed() -> void:
	button_type = "stage2"
	click_sound.play()
	$"../../Fade".show()
	$"../../Fade/fade_time".start()
	$"../../Fade/AnimationPlayer".play("fade_in")
	visible = false
	no_click = true
