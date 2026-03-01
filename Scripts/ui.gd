extends Sprite2D


@onready var coin_label=$"../.."

func set_coins(amount):
	coin_label.text=str(amount)
