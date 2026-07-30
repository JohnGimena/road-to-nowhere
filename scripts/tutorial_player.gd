extends CharacterBody2D
class_name tutorplayer

@onready var timer = $Timer
@onready var waitTimer = $WaitTime
@onready var stalk = $stalk
@onready var afterimageTimer = $afterimageTimer
@onready var slowTimer = $slowTimer
@onready var winEndlag = $winEndlag
signal moved
signal started
var damage = 1
var afterImage = preload("res://prefabs/afterImage.tscn")
var food = 500
var tilt = 0.1
var SPEED = 0
var portalled = false

func _ready() -> void:
	waitTimer.start()

func _process(delta: float) -> void:
	started.emit(waitTimer.time_left)

func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("left", "right", "up", "down")
	velocity = direction * SPEED
	if Input.is_key_pressed(KEY_W):
		rotation_degrees = -90
	elif Input.is_key_pressed(KEY_S):
		rotation_degrees = 90
	elif Input.is_key_pressed(KEY_A):
		rotation_degrees = 180
	elif Input.is_key_pressed(KEY_D):
		rotation_degrees = 0
	if Input.is_key_pressed(KEY_W) and Input.is_key_pressed(KEY_D):
		rotation_degrees = -45
	if Input.is_key_pressed(KEY_W) and Input.is_key_pressed(KEY_A):
		rotation_degrees = -135
	if Input.is_key_pressed(KEY_S) and Input.is_key_pressed(KEY_D):
		rotation_degrees = 45
	if Input.is_key_pressed(KEY_S) and Input.is_key_pressed(KEY_A):
		rotation_degrees = 135
	
	
	move_and_slide()

func _on_timer_timeout() -> void:
	food -= damage
	moved.emit(food)

	if food <= 0:
		get_tree().change_scene_to_file("res://prefabs/level_failed.tscn")

func _on_hitbox_area_entered(area: Area2D) -> void:
	if area is Slow:
		print("slow")
		SPEED = 100
		damage = 3
	if area is Portal:
		portalled = true
		timer.autostart = false
		timer.stop()
		slowTimer.start()
	if area is Apple:
		food += 50

func _on_hitbox_area_exited(area: Area2D) -> void:
	if area is Slow:
		print("fast")
		damage = 1
		SPEED = 600
	if area is Portal:
		winEndlag.start()


func _on_wait_time_timeout() -> void:
	SPEED = 600
	afterimageTimer.autostart = true
	afterimageTimer.start()
	timer.autostart = true
	timer.start()


func _on_slow_timeout() -> void:
	SPEED = SPEED * 0.75


func _on_win_endlag_timeout() -> void:
	get_tree().change_scene_to_file("res://prefabs/level_complete.tscn")


func _on_afterimage_timer_timeout() -> void:
	var image = afterImage.instantiate()
	image.position = global_position
	image.rotation_degrees = rotation_degrees + 90
	get_tree().root.add_child(image)


func _on_slow_timer_timeout() -> void:
	pass # Replace with function body.
