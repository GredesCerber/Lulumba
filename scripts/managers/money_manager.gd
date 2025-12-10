extends Node

var current_money: int = 0


func _ready():
	Global.money_collected.connect(_on_money_collected)


func _on_money_collected(money: int):
	current_money += money
	print(current_money)
