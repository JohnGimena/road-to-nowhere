extends Area2D

@onready var particles = $sparkR
@onready var hitsound: AudioStreamPlayer2D = $Clash
@onready var timer = $Timer

func  _ready() -> void:
	particles.visible = false
	particles.emitting = true

	
func _on_body_entered(body: Node2D) -> void:
	if body is Platform or body is Car:
		hitsound.play()
		particles.visible = true
		particles.emitting = true


func _on_body_exited(body: Node2D) -> void:
	if body is Platform or body is Car:
		particles.emitting = false
		hitsound.stop()
