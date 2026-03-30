class_name MainBootstrap
extends Node

@export var start_level_scene: PackedScene = preload("res://_world/level_root.tscn")

@onready var world_container: Node = $WorldContainer
@onready var ui_container: CanvasLayer = $UIContainer
@onready var transition_layer: CanvasLayer = $TransitionLayer

func _ready() -> void:
	load_level(start_level_scene)

func load_level(level_scene: PackedScene) -> Node:
	_clear_container(world_container)
	if level_scene == null:
		return null

	var level_instance := level_scene.instantiate()
	world_container.add_child(level_instance)
	return level_instance

func _clear_container(container: Node) -> void:
	for child in container.get_children():
		child.queue_free()
