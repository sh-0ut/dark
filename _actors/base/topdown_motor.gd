class_name TopdownMotor
extends ActorMotor

func physics_step(body: CharacterBody2D, config: Resource, input_frame: PlayerInputFrame, delta: float) -> void:
	if body == null:
		return
	if config == null:
		return
	if not (config is PlayerConfig):
		push_warning("TopdownMotor expected PlayerConfig.")
		return

	var player_config: PlayerConfig = config
	var desired_velocity := Vector2.ZERO

	if player_config.allow_move_input and input_frame != null:
		desired_velocity = input_frame.move_vector * player_config.move_speed

	var current_velocity := body.velocity
	var accel: float = 0.0
	if desired_velocity != Vector2.ZERO:
		var accel_time: float = max(player_config.time_to_full_speed, 0.001)
		accel = max(player_config.move_speed, 0.0) / accel_time
	else:
		var stop_time: float = max(player_config.time_to_stop, 0.001)
		accel = max(player_config.move_speed, 0.0) / stop_time

	body.velocity = current_velocity.move_toward(desired_velocity, accel * delta)
	body.move_and_slide()
