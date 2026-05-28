extends CharacterBody2D
class_name Player2

@onready var timer = $Timer
signal moved
var food = 500
var SPEED = 0

func _physics_process(delta: float) -> void:
	velocity.y = SPEED * -1
	var xDirection := Input.get_axis("ui_left", "ui_right")
	if xDirection:
		velocity.x = xDirection * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

func _on_timer_timeout() -> void:
	food -= 1
	moved.emit(food)

	if food <= 0:
		get_tree().change_scene_to_file("res://prefabs/level_failed.tscn")

func _on_hitbox_area_entered(area: Area2D) -> void:
	if area is Slow:
		print("slow")
		SPEED = 200

func _on_hitbox_area_exited(area: Area2D) -> void:
	if area is Slow:
		print("fast")
		SPEED = 900


func _on_wait_time_timeout() -> void:
	SPEED = 900
	timer.autostart = true
	timer.start()
