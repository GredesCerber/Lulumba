extends Node
class_name AttackController

@export var attack_ability: PackedScene

@export var attack_range: float = 90.0
@export var sword_damage: float = 5.0


func _on_timer_timeout():
	var knight := get_tree().get_first_node_in_group("player") as Node2D
	if knight == null:
		return

	var knight_pos = knight.global_position
	var enemies := get_tree().get_nodes_in_group("guys")
	enemies = enemies.filter(func(enemy: Node2D):
		return enemy.global_position.distance_squared_to(knight_pos) < pow(attack_range, 2)
	)
	if enemies.is_empty():
		return

	enemies.sort_custom(func(a: Node2D, b: Node2D):
		var a_distance = a.global_position.distance_squared_to(knight_pos)
		var b_distance = b.global_position.distance_squared_to(knight_pos)
		return a_distance < b_distance
	)
	var target_position = enemies[0].global_position
	var attack_instance := attack_ability.instantiate() as Attack
	var front_layer = get_tree().get_first_node_in_group("front_layer")
	front_layer.add_child(attack_instance)
	attack_instance.hitbox_component.damage = sword_damage
	attack_instance.global_position = (target_position + knight_pos) / 2
	attack_instance.look_at(target_position)
