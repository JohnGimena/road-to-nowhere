extends CharacterBody2D
class_name Player2

@onready var timer = $Timer
@onready var waitTimer = $WaitTime
@onready var winEndlag = $winEndlag
@onready var slowTimer = $slowTimer
@onready var sprite = $Sprite2D
@onready var afterimageTimer = $afterimageTimer
@onready var enginesound: AudioStreamPlayer2D = $Engine
@onready var hitsound: AudioStreamPlayer2D = $Hit
@onready var crashsound: AudioStreamPlayer2D = $Beep

var afterImage = preload("res://prefabs/afterImage.tscn")
signal moved
signal started
signal hit
var food = 800
var damage = 1
var tilt = 0.1
var SPEED = 0
var carIntegrity = 30
var debounce = false
var currentSpeed = 0

func _ready() -> void:
	waitTimer.start()
	enginesound.play()

func _process(delta: float) -> void:
	started.emit(waitTimer.time_left)
	print(currentSpeed)
	if carIntegrity > 30:
		carIntegrity = 30
		hit.emit(carIntegrity)
	if carIntegrity <= 0:
		carIntegrity = 0
		hit.emit(carIntegrity)

func _physics_process(delta: float) -> void:
	SPEED = currentSpeed
	velocity.y = SPEED * -1
	var xDirection = Input.get_axis("left", "right")
	if xDirection:
		rotation_degrees = 90 + 25 * xDirection
		velocity.x = xDirection * SPEED / 2
	else:
		rotation_degrees = 90
		velocity.x = move_toward(velocity.y, 0, SPEED)

	move_and_slide()

func _on_timer_timeout() -> void:
	food -= damage
	moved.emit(food)

	if food <= 0 or carIntegrity <= 0:
		get_tree().change_scene_to_file("res://prefabs/level_failed.tscn")

func _on_hitbox_area_entered(area: Area2D) -> void:
	if area is Slow:
		damage = 5
		print("slow")
		currentSpeed = currentSpeed - 400
	if area is Portal:
		timer.autostart = false
		timer.stop()
		slowTimer.start()
	if area is Apple:
		food += 100
		carIntegrity += 1
		hit.emit(carIntegrity)

func _on_hitbox_area_exited(area: Area2D) -> void:
	if area is Slow:
		print("fast")
		damage = 1
		currentSpeed = currentSpeed + 400
	if area is Portal:
		winEndlag.start()


func _on_wait_time_timeout() -> void:
	currentSpeed = 600
	afterimageTimer.autostart = true
	afterimageTimer.start()
	timer.autostart = true
	timer.start()

func _on_slow_timer_timeout() -> void:
	currentSpeed = currentSpeed * 0.75


func _on_win_endlag_timeout() -> void:
	get_tree().change_scene_to_file("res://prefabs/level_complete.tscn")


func _on_afterimage_timer_timeout() -> void:
	var image = afterImage.instantiate()
	image.position = global_position
	image.rotation_degrees = rotation_degrees + -90
	get_tree().root.add_child(image)


func _on_hitbox_body_entered(body: Node2D) -> void:
	if body is Platform:
		print(carIntegrity)
		hitsound.play()
		if not debounce:
			carIntegrity -= 1
			debounce = true
			hit.emit(carIntegrity)
	if body is Spinner or body is Spinnerleft:
		crashsound.play()

func _on_hitbox_body_exited(body: Node2D) -> void:
	if body is Platform:
		print(carIntegrity)
		if debounce:
			debounce = false
