extends Node2D
class_name Coin

@export var value: int = 5


func _on_area_2d_area_entered(_area):
	Global.money_collected.emit(value)
	queue_free()
