extends Area2D
class_name Apple
@onready var animation : AnimatedSprite2D = $AnimatedSprite2D
@onready var despawnTimer = $Despawn
@onready var sprite = $AnimatedSprite2D

func _on_body_entered(body: Node2D) -> void:
	despawnTimer.start()

func _on_despawn_timeout() -> void:
	queue_free()

func _on_ready() -> void:
	animation.play("idle")
	
