extends CharacterBody2D

signal moved
var food = 1000
const SPEED = 900.0
const JUMP_VELOCITY = -400.0


var num_bullets = 3

func _physics_process(delta: float) -> void:
	velocity.x = SPEED
	var yDirection := Input.get_axis("ui_up", "ui_down")
	if yDirection:
		velocity.y = yDirection * SPEED
	else:
		velocity.y = move_toward(velocity.y, 0, SPEED)

	move_and_slide()

func _on_timer_timeout() -> void:
	food -= 1
	moved.emit(food)
	print(food)

	if food <= 0:
		get_tree().change_scene_to_file("res://prefabs/level_failed.tscn")
