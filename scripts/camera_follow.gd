
extends Camera3D

@export var target: Node3D
@export var height: float = 4.0
@export var distance: float = 7.0
@export var smooth_speed: float = 5.0
@export var look_height: float = 1.5

func _process(delta: float) -> void:
    if target == null:
        return

    var offset = target.global_transform.basis * Vector3(
        0.0,
        height,
        distance
    )

    var desired_position = target.global_position + offset

    var weight = 1.0 - exp(-smooth_speed * delta)

    global_position = global_position.lerp(
        desired_position,
        weight
    )

    look_at(
        target.global_position + Vector3.UP * look_height,
        Vector3.UP
    )
