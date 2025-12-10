extends Node

@export var end_screen_scene: PackedScene

@onready var character_body_2d: CharacterBody2D = %CharacterBody2D


func _ready():
	character_body_2d.health_component.died.connect(_on_player_died)


func _on_player_died():
	var end_screen_instance := end_screen_scene.instantiate() as EndScreen
	add_child(end_screen_instance)
