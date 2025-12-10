extends CharacterBody2D
class_name Enemy

@export var max_speed: float = 50.0

@onready var health_component: HealthComponent = $HealthComponent


func _ready():
	health_component.died.connect(_on_died)


func _process(_delta):
	var direction = _get_direction_to_player()
	velocity = max_speed * direction
	move_and_slide()


func _get_direction_to_player() -> Vector2:
	var player := get_tree().get_first_node_in_group("player") as Node2D
	if player != null:
		return (player.global_position - global_position).normalized()
	return Vector2.ZERO


func _on_died():
	queue_free()
