extends CharacterBody2D
class_name  Enemy

const SPEED = 200.0
@export var player : CharacterBody2D

func _physics_process(_delta: float) -> void:
	var direction = (player.global_position - global_position).normalized()
	velocity = direction * SPEED
	move_and_slide()
