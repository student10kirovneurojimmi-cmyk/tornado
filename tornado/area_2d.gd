extends Area2D

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	print("Столкновение с:", body.name)

	if body.has_method("add_coin"):
		body.add_coin()
		queue_free()
