extends Label

var current_money: int = 0

func _ready():
	Global.money_collected.connect(_on_money_collected)


func _on_money_collected(money: int):
	current_money += money






func _process(_delta: float) -> void:
	text = "GOLD: " + str(current_money)
