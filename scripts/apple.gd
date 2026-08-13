extends Area2D
class_name Apple
@onready var despawnTimer = $Despawn
@onready var sprite = $AnimatedSprite2D

func _on_body_entered(body: Node2D) -> void:
	despawnTimer.start()

func _on_despawn_timeout() -> void:
	queue_free()
