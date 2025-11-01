class_name Projectile extends Node3D


const speed: float = 5.0
const life_time: float = 5.000

@export var speed_multiplier: float = 10.0
@export var life_cycle: float = life_time
@export var direction: Vector3

@export var damage: int = 1


func _physics_process(
	delta: float,
) -> void:
	position += direction * ( speed * speed_multiplier ) * delta
	
	life_cycle -= delta
	if life_cycle <= 0.0:
		queue_free()


func _on_area_3d_area_entered(
	area: Area3D,
) -> void:
	var target: MeshInstance3D = area.get_parent()
	if target.has_method("hit"):
		target.call("hit", self)
		queue_free()
