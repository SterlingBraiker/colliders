extends MeshInstance3D


func _on_target_prediction_pos(
	pos: Vector3
) -> void:
	position = pos
