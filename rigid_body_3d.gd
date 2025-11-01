extends RigidBody3D


signal new_pos(pos: Vector3)


var base_timer: float = 1.5
var timer: float = base_timer
var bApplyForce: bool = false


func _physics_process(
	_delta: float,
) -> void:
	new_pos.emit(global_position)
	
	
func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		test_apply_force()
	

func do_add_constant_force(
	delta: float,
) -> void:
	timer -= delta
	if timer <= 0:
		timer = base_timer
		bApplyForce = not bApplyForce
		
		toggle_force(bApplyForce)
	
	
func do_apply_force(
	delta: float,
) -> void:
	timer -= delta
	if timer <= 0:
		timer = base_timer
		test_apply_force()


func test_apply_force(
) -> void:
	apply_central_force(Vector3(0, 500, 0))
	apply_torque_impulse(Vector3(0, 0, 10))
	#apply_torque(Vector3(0, 10, 0))
	print("applying force again :" + str(randi()))


func toggle_force(
	b: bool,
) -> void:	
	if b:
		add_constant_force(Vector3(0, 15, 0))
	else:
		constant_force = Vector3.ZERO
	
	
	print("applying force? : " + str(b))
