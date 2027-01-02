extends Node3D

@export var sun: DirectionalLight3D
@export var world_env: WorldEnvironment
@export var cycle_speed: float = 0.03
@export var rain_particles: GPUParticles3D

var time_of_day: float = 0.35
var is_raining: bool = false

func _ready() -> void:
	if rain_particles:
		rain_particles.emitting = false
	update_lighting()

func _process(delta: float) -> void:
	time_of_day = fmod(time_of_day + delta * cycle_speed, 1.0)
	update_lighting()

func update_lighting() -> void:
	if not sun or not world_env:
		return
	var sun_angle: float = (time_of_day * 360.0) - 90.0
	sun.rotation_degrees.x = sun_angle
	var elevation: float = sin(time_of_day * TAU)
	var env: Environment = world_env.environment
	if elevation > 0.15:
		sun.light_color = Color(1.0, 0.96, 0.88)
		sun.light_energy = 1.25 if not is_raining else 0.55
		if env:
			env.ambient_light_energy = 0.85 if not is_raining else 0.55
			env.fog_density = 0.003 if not is_raining else 0.012
	elif elevation > -0.1:
		sun.light_color = Color(1.0, 0.58, 0.32)
		sun.light_energy = 0.85
		if env:
			env.ambient_light_energy = 0.6
			env.fog_density = 0.006
	else:
		sun.light_color = Color(0.28, 0.38, 0.65)
		sun.light_energy = 0.25
		if env:
			env.ambient_light_energy = 0.35
			env.fog_density = 0.008

func toggle_rain() -> void:
	is_raining = not is_raining
	if rain_particles:
		rain_particles.emitting = is_raining
