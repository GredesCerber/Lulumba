extends CharacterBody2D
class_name PlayerCharacter

@export var max_speed: float = 150.0
@export var acceleration: float = 0.15

@onready var health_component: HealthComponent = $HealthComponent
@onready var grace_period_timer: Timer = $graceperiod
@onready var progress_bar: ProgressBar = $ProgressBar

var enemies_colliding: int = 0


func _ready():
	health_component.died.connect(_on_died)
	health_component.health_changed.connect(_on_health_changed)
	_update_health_bar()


func _process(_delta: float) -> void:
	var movement = _movement_vector()
	var direction = movement.normalized()
	var target_velocity = max_speed * direction
	velocity = velocity.lerp(target_velocity, acceleration)
	move_and_slide()


func _movement_vector() -> Vector2:
	var movement_x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	var movement_y = Input.get_action_strength("move_down") - Input.get_action_strength("move_up")
	return Vector2(movement_x, movement_y)


func _check_if_damaged():
	if enemies_colliding == 0 or not grace_period_timer.is_stopped():
		return
	health_component.take_damage(1)
	grace_period_timer.start()


func _update_health_bar():
	progress_bar.value = health_component.get_health_value()


func _on_knighthurtbox_area_entered(_area):
	enemies_colliding += 1
	_check_if_damaged()


func _on_knighthurtbox_area_exited(_area):
	enemies_colliding -= 1


func _on_died():
	queue_free()


func _on_health_changed():
	_update_health_bar()


func _on_graceperiod_timeout():
	_check_if_damaged()
