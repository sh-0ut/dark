class_name PlayerActor
extends CharacterBody2D

@export var config: PlayerConfig

@onready var visual_root: Node2D = $VisualRoot
@onready var facing_pivot: Node2D = $VisualRoot/FacingPivot
#@onready var camera_anchor: Marker2D = $CameraAnchor
@onready var follow_camera: Camera2D = $CameraAnchor/Camera2D
#@onready var hitbox_anchor: Marker2D = $HitboxAnchor
#@onready var hurtbox_anchor: Marker2D = $HurtboxAnchor

@onready var input_adapter: PlayerInputAdapter = $LogicRoot/PlayerInputAdapter
@onready var motor: ActorMotor = $LogicRoot/TopdownMotor
@onready var traits_manager: PlayerTraitsManager = $LogicRoot/PlayerTraitsManager

func _ready() -> void:
	if config == null or input_adapter == null or motor == null or traits_manager == null:
		return
	_apply_camera_config()
	traits_manager.sync_facing_trait(self, config.face_cursor_enabled)

func _physics_process(delta: float) -> void:
	if config == null or input_adapter == null or motor == null or traits_manager == null:
		return

	var input_frame := input_adapter.build_input_frame(global_position, config.deadzone)
	motor.physics_step(self, config, input_frame, delta)
	traits_manager.sync_facing_trait(self, config.face_cursor_enabled)
	traits_manager.update_facing(self, facing_pivot, input_frame.aim_position)

func _apply_camera_config() -> void:
	if follow_camera == null or config == null:
		return
	# follow_camera.process_callback = Camera2D.CAMERA2D_PROCESS_PHYSICS
	follow_camera.enabled = config.camera_follow_enabled
	follow_camera.position_smoothing_enabled = config.camera_smoothing_enabled
	follow_camera.position_smoothing_speed = config.camera_smoothing_speed
	if config.camera_follow_enabled:
		follow_camera.make_current()
