class_name PlayerTraitsManager
extends Node

const FACING_CURSOR_TRAIT_PATH := "res://_traits/movement/facing_cursor.gd"

var _facing_cursor_trait_script: Script

func _ready() -> void:
	_facing_cursor_trait_script = load(FACING_CURSOR_TRAIT_PATH)

func sync_facing_trait(actor: CharacterBody2D, enabled: bool) -> void:
	if actor == null:
		return
	if _facing_cursor_trait_script == null:
		return

	var has_trait := GTraits.is_a(_facing_cursor_trait_script, actor)
	if enabled and not has_trait:
		GTraits.add_trait_to(_facing_cursor_trait_script, actor)
	elif not enabled and has_trait:
		GTraits.remove_trait_from(_facing_cursor_trait_script, actor)

func update_facing(actor: CharacterBody2D, pivot: Node2D, aim_position: Vector2) -> void:
	if actor == null:
		return
	if _facing_cursor_trait_script == null:
		return
	if not GTraits.is_a(_facing_cursor_trait_script, actor):
		return

	var facing_cursor_trait := GTraits.as_a(_facing_cursor_trait_script, actor)
	if facing_cursor_trait == null:
		return
	facing_cursor_trait.update_facing(pivot, actor.global_position, aim_position)
