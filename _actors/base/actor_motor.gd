class_name ActorMotor
extends Node

func physics_step(_body: CharacterBody2D, _config: Resource, _input_frame: PlayerInputFrame, _delta: float) -> void:
	push_warning("ActorMotor.physics_step() must be overridden.")
