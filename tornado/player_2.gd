extends CharacterBody2D

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var label = $"../CanvasLayer/Label"
@onready var collision = $CollisionShape2D  # Добавьте этот узел, если его нет

var coins = 0
var is_dead = false
const SPEED = 300.0
const JUMP_FORCE = -700.0
const GRAVITY = 1000.0

func _ready():
	add_to_group("player")

func _physics_process(delta):
	if is_dead:
		return
	
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	var direction = Input.get_axis("ui_left", "ui_right")

	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_FORCE

	if direction < 0:
		anim.flip_h = true
	elif direction > 0:
		anim.flip_h = false

	if not is_on_floor():
		if anim.sprite_frames.has_animation("jump"):
			if anim.animation != "jump":
				anim.play("jump")
		else:
			if anim.animation != "run":
				anim.play("run")
	else:
		if direction == 0:
			if anim.animation != "idle":
				anim.play("idle")
		else:
			if anim.animation != "run":
				anim.play("run")

	move_and_slide()

func add_coin():
	coins += 1
	label.text = "Монеты: " + str(coins)
	print("Монет: ", coins)

func die():
	if is_dead:
		return
	
	is_dead = true
	
	# 1. Останавливаем движение
	velocity = Vector2.ZERO
	set_physics_process(false)
	
	# 2. Отключаем коллизию (чтобы не было повторных касаний)
	if collision:
		collision.disabled = true
	
	# 3. Визуальный эффект - вспышка красным
	var tween = create_tween()
	tween.tween_property(self, "modulate", Color.RED, 0.1)
	tween.tween_property(self, "modulate", Color.WHITE, 0.1)
	tween.tween_property(self, "modulate", Color.RED, 0.1)
	tween.tween_property(self, "modulate", Color.WHITE, 0.1)
	
	# 4. Анимация смерти (если есть)
	if anim.sprite_frames.has_animation("die"):
		anim.play("die")
		await anim.animation_finished
	else:
		# Ждём окончания твина
		await tween.finished
	
	# 5. Перезагружаем сцену
	get_tree().reload_current_scene()
