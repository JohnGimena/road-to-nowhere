extends CharacterBody2D
class_name Player3

@onready var timer = $Timer
@onready var waitTimer = $WaitTime
signal moved
signal started
var food = 1000
var SPEED = 0

func _ready() -> void:
	waitTimer.start()

func _process(delta: float) -> void:
	started.emit(waitTimer.time_left)
	if waitTimer.timeout:
		started.emit("end")

func _physics_process(delta: float) -> void:
	velocity.y = SPEED 
	var xDirection := Input.get_axis("left", "right")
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
		SPEED = 100

func _on_hitbox_area_exited(area: Area2D) -> void:
	if area is Slow:
		print("fast")
		SPEED = 450


func _on_wait_time_timeout() -> void:
	SPEED = 450
	timer.autostart = true
	timer.start()
