extends CharacterBody3D

@export var speed: float = 6.0
@export var jump_velocity: float = 5.0

var gravity: float = 9.8

func _physics_process(delta):
    if not is_on_floor():
        velocity.y -= gravity * delta

    if Input.is_action_just_pressed("ui_accept") and is_on_floor():
        velocity.y = jump_velocity

    var input_dir = Input.get_vector(
        "ui_left", "ui_right",
        "ui_up", "ui_down"
    )

    var direction = Vector3(
        input_dir.x, 0, input_dir.y
    )
if direction.length() > 0.01:
    look_at(global_position + direction, Vector3.UP)
@export var run_speed: float = 9.0

    var current_speed = speed

if Input.is_key_pressed(KEY_SHIFT):
    current_speed = run_speed

velocity.x = direction.x * current_speed
velocity.z = direction.z * current_speed

    move_and_slide()
