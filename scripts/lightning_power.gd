
extends Node3D

@export var damage: float = 30.0
@export var cooldown: float = 3.0

var cooldown_timer: float = 0.0

func _process(delta):
	if cooldown_timer > 0:
		cooldown_timer -= delta

func use_power(target: Node3D):
	if cooldown_timer > 0:
		return

	cooldown_timer = cooldown

	if target != null and target.has_method("take_damage"):
		target.take_damage(damage)

	print("KAÏRO utilise le pouvoir de foudre ! ⚡")
