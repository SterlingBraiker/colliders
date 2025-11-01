extends PathFollow3D


signal path_point_changed(x: Vector3)


func _ready():
	path_point_changed.connect(get_node("target")._on_pathfollow3d_path_point_changed)
	
	
func _physics_process(
	delta: float,
) -> void:
	progress += ( delta * 3 )
	path_point_changed.emit(global_position, delta)
