# @trait
class_name FacingCursorTrait
extends Node

func update_facing(pivot: Node2D, actor_position: Vector2, aim_position: Vector2) -> void:
	if pivot == null:
		return

	var direction := aim_position - actor_position
	if direction.length() <= 0.001:
		return

	pivot.rotation = direction.angle()
