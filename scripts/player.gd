extends CharacterBody2D
class_name Player

@onready var timer = $Timer
@onready var waitTimer = $WaitTime
@onready var stalk = $stalk
@onready var slowTimer = $slowTimer
@onready var winEndlag = $winEndlag
signal moved
signal started
var damage = 1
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
		rotation_degrees = 25 * yDirection
		stalk.rotate(yDirection * tilt * delta * 5)
		velocity.y = yDirection * SPEED / 2
	else:
		rotation = 0 
		stalk.rotation_degrees = 90
		velocity.y = move_toward(velocity.y, 0, SPEED)

	move_and_slide()

func _on_timer_timeout() -> void:
	food -= damage
	moved.emit(food)

	if food <= 0:
		get_tree().change_scene_to_file("res://prefabs/level_failed.tscn")

func _on_hitbox_area_entered(area: Area2D) -> void:
	if area is Slow:
		print("slow")
		SPEED = 200
		damage = 3
	if area is Portal:
		timer.autostart = false
		timer.stop()
		slowTimer.start()
	if area is Apple:
		food += 100

func _on_hitbox_area_exited(area: Area2D) -> void:
	if area is Slow:
		print("fast")
		damage = 1
		SPEED = 900
	if area is Portal:
		winEndlag.start()


func _on_wait_time_timeout() -> void:
	SPEED = 900
	timer.autostart = true
	timer.start()


func _on_slow_timeout() -> void:
	SPEED = SPEED * 0.75


func _on_win_endlag_timeout() -> void:
	get_tree().change_scene_to_file("res://prefabs/level_complete.tscn")
