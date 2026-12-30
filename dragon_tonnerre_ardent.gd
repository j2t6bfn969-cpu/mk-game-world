extends Node3D

@export var damage: float = 150.0
@export var cooldown: float = 15.0

var cooldown_timer: float = 0.0

func _process(delta):
    if cooldown_timer > 0.0:
        cooldown_timer -= delta

func activate_fusion():
    if cooldown_timer > 0.0:
        return false

    cooldown_timer = cooldown
    print("DRAGON DU TONNERRE ARDENT ACTIVÉ !")
    return true
