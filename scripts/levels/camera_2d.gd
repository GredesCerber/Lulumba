extends Camera2D

@onready var character_body_2d: Node2D = %CharacterBody2D


func _process(_delta):
	if character_body_2d == null:
		return
	global_position = character_body_2d.global_position
