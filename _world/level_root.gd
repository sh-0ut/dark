class_name LevelRoot
extends Node2D

@export var player_scene: PackedScene = preload("res://_actors/player/player_actor.tscn")

@onready var player_spawn: Marker2D = $Environment/SpawnPoints/PlayerSpawn
@onready var actors_container: Node = $Actors

var player: Node2D

func _ready() -> void:
	spawn_player()

func spawn_player() -> void:
	if player_scene == null:
		push_warning("LevelRoot has no player_scene assigned.")
		return

	var instance := player_scene.instantiate()
	if not (instance is Node2D):
		push_warning("Spawned player scene must inherit Node2D.")
		return

	player = instance
	actors_container.add_child(player)
	player.global_position = player_spawn.global_position
