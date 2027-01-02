extends VehicleBody3D

@export var max_engine_force: float = 220.0
@export var max_brake_force: float = 12.0
@export var max_steer_angle: float = 0.45
@export var steer_speed: float = 5.0

func _physics_process(delta: float) -> void:
	var steer_input: float = Input.get_axis("ui_left", "ui_right")
	var throttle_input: float = Input.get_axis("ui_down", "ui_up")

	steering = move_toward(steering, steer_input * max_steer_angle, steer_speed * delta)

	if throttle_input > 0.0:
		engine_force = throttle_input * max_engine_force
		brake = 0.0
	elif throttle_input < 0.0:
		engine_force = throttle_input * (max_engine_force * 0.6)
		brake = 0.0
	else:
		engine_force = 0.0
		brake = 0.5

	if Input.is_action_pressed("ui_accept"):
		brake = max_brake_force
