extends Sprite2D

func _process(delta: float) -> void:
	pass


func _on_duration_timeout() -> void:
	queue_free()
