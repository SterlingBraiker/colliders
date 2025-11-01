extends Camera3D


func _on_target_new_pos(
	pos: Vector3,
) -> void:
	look_at(pos)
