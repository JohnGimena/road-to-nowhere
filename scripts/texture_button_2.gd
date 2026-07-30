extends TextureButton

@onready var timer = $Timer
@onready var exitTimer = $exitTimer
var scaleLimitup = 2
var regularSize = 1.7

func _on_mouse_entered() -> void:
	timer.autostart = true
	exitTimer.stop()
	timer.start()


func _on_timer_timeout() -> void:
	if scale.x <= scaleLimitup:
		scale.x += 0.05
		scale.y += 0.05
		print(scale)

func _on_mouse_exited() -> void:
	exitTimer.autostart = true
	timer.stop()
	exitTimer.start()


func _on_exit_timer_timeout() -> void:
	if scale.x >= regularSize:
		scale.x -= 0.05
		scale.y -= 0.05  
		print(scale)


func _on_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level_2.tscn")
