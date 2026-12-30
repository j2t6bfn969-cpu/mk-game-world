
extends Camera3D

@export var target: Node3D
@export var height: float = 4.0
@export var distance: float = 7.0
@export var smooth_speed: float = 5.0

func _process(delta):
	if target == null:
		return

	var desired_position = target.global_position + Vector3(0, height, distance)
	global_position = global_position.lerp(desired_position, smooth_speed * delta)
	look_at(target.global_position + Vector3(0, 1.5, 0), Vector3.UP)
