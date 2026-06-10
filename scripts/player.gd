extends CharacterBody2D
class_name Player

@onready var timer = $Timer
@onready var waitTimer = $WaitTime
@onready var salk = $stalk
signal moved
signal started
var food = 500
var tilt = 0.1
var SPEED = 0

func _ready() -> void:
	waitTimer.start()

func _process(delta: float) -> void:
	started.emit(waitTimer.time_left)
	

func _physics_process(delta: float) -> void:
	velocity.x = SPEED
	var yDirection = Input.get_axis("up", "down")
	if yDirection:
		rotate(yDirection * tilt * delta)
		velocity.y = yDirection * SPEED / 2
	else:
		rotation = 0 
		velocity.y = move_toward(velocity.y, 0, SPEED)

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
