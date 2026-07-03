extends CharacterBody2D

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var coins = 0

const SPEED = 300.0
const JUMP_FORCE = -400.0
const GRAVITY = 1000.0

func _physics_process(delta):
	# гравитация
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	# движение влево и вправо
	var direction = Input.get_axis("ui_left", "ui_right")

	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	# прыжок
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_FORCE

	# ПОВОРОТ ПЕРСОНАЖА
	if direction < 0:
		anim.flip_h = true
	elif direction > 0:
		anim.flip_h = false

	# АНИМАЦИИ (idle, run, jump)
	if not is_on_floor():
		# В воздухе - анимация прыжка
		if anim.sprite_frames.has_animation("jump"):
			if anim.animation != "jump":
				anim.play("jump")
		else:
			# Если нет анимации прыжка, используем run
			if anim.animation != "run":
				anim.play("run")
	else:
		# На земле
		if direction == 0:
			# Стоим
			if anim.animation != "idle":
				anim.play("idle")
		else:
			# Бежим
			if anim.animation != "run":
				anim.play("run")

	# применяем движение
	move_and_slide()

func add_coin():
	coins += 1
	print("Монетки: ", coins)
