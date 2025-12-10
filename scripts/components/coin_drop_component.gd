extends Node
class_name CoinDropComponent

@export var drop_chance: float = 0.5
@export var coin_scene: PackedScene
@export var health_component: Node


func _ready():
	(health_component as HealthComponent).died.connect(_on_died)


func _on_died():
	if randf() >= drop_chance:
		return
	if coin_scene == null:
		return

	if not owner is Node2D:
		return

	var spawn_pos = (owner as Node2D).global_position
	var coin_instance := coin_scene.instantiate() as Node2D
	var back_layer = get_tree().get_first_node_in_group("back_layer")
	back_layer.add_child(coin_instance)
	coin_instance.global_position = spawn_pos

