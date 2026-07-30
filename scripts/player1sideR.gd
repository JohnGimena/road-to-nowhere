extends Area2D

@onready var particles = $sparkR


func _on_body_entered(body: Node2D) -> void:
	if body is Platform:
		particles.emitting = true


func _on_body_exited(body: Node2D) -> void:
	if body is Platform:
		particles.emitting = false
