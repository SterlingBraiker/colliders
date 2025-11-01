extends Node3D

@export var delay: float = 1.0

var current_delay: float
var projectile: PackedScene = preload("res://projectile.tscn")


func _physics_process(delta: float) -> void:
	current_delay -= delta
	
	if current_delay <= 0.0:
		var instance: Projectile = projectile.instantiate()
		add_child(instance)
		fire_at_enemy(instance)
		
		current_delay += delay
		
		
func fire_at_enemy(
	_projectile: Projectile,
) -> void:
	# 1. Find distance from spawner to predicted position
	# 2. Calculate time to reach target given projectile speed
	# 3. Find target position, target velocity. Calculate ( position ) + ( velocity * time )
	# to find predicted position
	# 4. Shoot at predicted position
	var target	= get_node("/root/World/Path3D/PathFollow3D/target")
	
	# get projectile speed
	var target_velocity: Vector3	= target.get("velocity")
	var target_current_pos: Vector3	= target.get("current_pos")
	var projectile_speed: float		= ( _projectile.get("speed") * _projectile.get("speed_multiplier") )
	
	# calculate travel time
	var dist_to_target: float = (target_current_pos - global_position).length()
	var time_to_target: float = dist_to_target / projectile_speed
	 
	# predict position based on travel time
	var predicted_pos: Vector3 = target_current_pos + ( target_velocity * time_to_target )
	
	# aim at the prediction
	_projectile.look_at(predicted_pos, Vector3(0, 1, 0), true)
	# make sure to get global positions, not local positions
	_projectile.set(
		"direction", (predicted_pos - _projectile.get("global_position")).normalized(),
	)
