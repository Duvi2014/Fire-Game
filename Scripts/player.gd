extends CharacterBody2D

const SPEED = 500
const JUMP_VELOCITY = -450


@onready var anim = $Sprite2D

var coins=0
@onready var hud = get_node("/root/Map/CanvasLayer");

func add_coin():
	coins+=1
	hud.set_coins(coins)

func _physics_process(delta):
	
	# Aplicar gravedad
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Salto
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Movimiento horizontal
	var direction := Input.get_axis("ui_left", "ui_right")
	
	if direction != 0:
		anim.flip_h=direction<0
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	# Aplicar movimiento
	move_and_slide()

	# Animaciones
	if not is_on_floor():
		if velocity.y < 0:
			anim.play("jump")
		else:
			anim.play("fall")
			
	else:
		if direction != 0:
			anim.play("run")
		else:
			anim.play("idle")
