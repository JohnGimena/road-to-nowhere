extends StaticBody2D
class_name Spinnerleft

var rot = 5

func _process(delta: float) -> void:
	rotation_degrees = rotation_degrees + rot
