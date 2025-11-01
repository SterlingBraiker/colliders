extends MeshInstance3D


signal health_changed(i: int)
signal predicted_pos(v: Vector3)

@export var health:	int: get = get_health, set = set_health

@export var previous_pos: 	Vector3
@export var current_pos: 	Vector3
@export var velocity: 		Vector3


func _on_health_changed(
	_health: int,
) -> void:
	if _health <= 0:
		queue_free()
	
	
func _on_area_3d_body_entered(
	body: Node3D,
) -> void:
	print("target hit")
	if body.get_parent() is Projectile:
		health -= 1
		health_changed.emit(health)


func _on_area_3d_area_entered(
	area: Area3D,
) -> void:
	print("target hit")
	if area.get_parent() is Projectile:
		health -= 1
		health_changed.emit(health)


func _on_pathfollow3d_path_point_changed(
	pos: Vector3,
	delta: float,
) -> void:
	previous_pos	= current_pos
	current_pos		= pos
	velocity		= ( current_pos - previous_pos ) / delta
	
	predict_future_pos()


func get_health(
) -> int:
	return health


func set_health(
	v: int,
) -> void:
	health = v
	print("healh is now :" + str(health))
	health_changed.emit(health)
	

func predict_future_pos(
) -> void:
	var prediction: Vector3 = current_pos + ( velocity )
	predicted_pos.emit(prediction)


func hit(
	projectile: Projectile,
) -> void:	
	if projectile:
		health -= projectile.get("damage")
		health_changed.emit(health)
