extends Camera3D

@onready var spring_arm = $"../SpringArm3D/SpringPosition"
@export var lerp_power: float = 1.0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position = lerp(position, spring_arm.position, delta*lerp_power)
