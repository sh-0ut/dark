class_name PlayerInputAdapter
extends Node

func build_input_frame(actor_global_position: Vector2, deadzone: float) -> PlayerInputFrame:
	var frame := PlayerInputFrame.new()

	var raw_move := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var deadzone_sq := deadzone * deadzone
	if raw_move.length_squared() < deadzone_sq:
		raw_move = Vector2.ZERO

	frame.move_vector = raw_move.normalized() if raw_move != Vector2.ZERO else Vector2.ZERO

	var mouse_world := _get_mouse_world_position()
	frame.aim_position = mouse_world

	var aim_dir := mouse_world - actor_global_position
	frame.aim_direction = aim_dir.normalized() if aim_dir.length() > 0.001 else Vector2.RIGHT

	return frame


func _get_mouse_world_position() -> Vector2:
	var viewport := get_viewport()
	if viewport == null:
		return Vector2.ZERO

	return viewport.get_camera_2d().get_global_mouse_position() if viewport.get_camera_2d() else viewport.get_mouse_position()
