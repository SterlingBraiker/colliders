extends Node3D


func _process(
	_delta: float,
) -> void:
	var result: Vector2i = get_window().mouse_get_position()
	print(str(result))
	

func _cleanup(
) -> void:
	queue_free()
