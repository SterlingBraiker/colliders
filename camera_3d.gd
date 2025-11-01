extends Camera3D


func _process(
	_delta: float,
) -> void:
	var target: Node3D = get_node("/root/World/Path3D/PathFollow3D")
	if target:
		look_at(target.position)
