
extends Node3D

@export var speed: float = 18.0
@export var lifetime: float = 3.0

var direction: Vector3 = Vector3.FORWARD
var timer: float = 0.0

func _physics_process(delta):
    global_position += direction * speed * delta

    timer += delta
    if timer >= lifetime:
        queue_free()
