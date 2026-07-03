extends Area2D

@export var speed: float = 100.0
@export var distance: float = 200.0

var direction = 1
var start_position: Vector2
var player: CharacterBody2D = null

@onready var sprite = $AnimatedSprite2D

func _ready():
	start_position = global_position
	player = get_tree().get_first_node_in_group("player")
	add_to_group("traps")
	
	if sprite:
		sprite.play("default")
	
	body_entered.connect(_on_body_entered)

func _physics_process(delta):
	# Простое патрулирование влево-вправо
	position.x += direction * speed * delta

	if position.x >= start_position.x + distance:
		direction = -1

	if position.x <= start_position.x - distance:
		direction = 1

	sprite.flip_h = direction < 0

func _on_body_entered(body):
	if body.is_in_group("player"):
		if player and player.has_method("die"):
			player.die()
		else:
			get_tree().reload_current_scene()
