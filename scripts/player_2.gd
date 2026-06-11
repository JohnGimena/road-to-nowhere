extends CharacterBody2D
class_name Player2

@onready var timer = $Timer
@onready var waitTimer = $WaitTime
@onready var winEndlag = $winEndlag
@onready var slowTimer = $slowTimer
@onready var stalk = $stalk
signal moved
signal started
var food = 800
var tilt = 0.1
var SPEED = 0

func _ready() -> void:
	waitTimer.start()

func _process(delta: float) -> void:
	started.emit(waitTimer.time_left)
	if waitTimer.timeout:
		started.emit("end")

func _physics_process(delta: float) -> void:
	velocity.y = SPEED * -1
	var xDirection = Input.get_axis("left", "right")
	if xDirection:
		rotate(xDirection * tilt * delta)
		stalk.rotate(xDirection * tilt * delta * 5)
		velocity.x = xDirection * SPEED / 2
	else:
		rotation_degrees = 90
		stalk.rotation_degrees = 0
		velocity.x = move_toward(velocity.y, 0, SPEED)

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
	if area is Portal:
		timer.autostart = false
		timer.stop()
		slowTimer.start()

func _on_hitbox_area_exited(area: Area2D) -> void:
	if area is Slow:
		print("fast")
		SPEED = 900
	if area is Portal:
		winEndlag.start()


func _on_wait_time_timeout() -> void:
	SPEED = 900
	timer.autostart = true
	timer.start()

func _on_slow_timer_timeout() -> void:
	SPEED = SPEED * 0.75


func _on_win_endlag_timeout() -> void:
	get_tree().change_scene_to_file("res://prefabs/level_complete.tscn")
