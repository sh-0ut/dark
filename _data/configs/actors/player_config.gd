class_name PlayerConfig
extends Resource

@export_group("Movement")
@export var move_speed: float = 180.0
@export var time_to_full_speed: float = 0.15
@export var time_to_stop: float = 0.12

@export_group("Input")
@export var allow_move_input: bool = true
@export var deadzone: float = 0.12

@export_group("Facing")
@export var face_cursor_enabled: bool = true

@export_group("Camera")
@export var camera_follow_enabled: bool = true
@export var camera_smoothing_enabled: bool = true
@export var camera_smoothing_speed: float = 8.0
