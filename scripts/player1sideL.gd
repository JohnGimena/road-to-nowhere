extends Area2D

@onready var particles = $sparkL
@onready var hitsound: AudioStreamPlayer2D = $Clash

func  _ready() -> void:
	particles.visible = false
	particles.emitting = true

func _on_body_entered(body: Node2D) -> void:
	if body is Platform:
		hitsound.play()
		particles.visible = true
		particles.emitting = true


func _on_body_exited(body: Node2D) -> void:
	if body is Platform:
		particles.emitting = false
		hitsound.stop()
