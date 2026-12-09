extends CharacterBody2D


const SPEED = 175.0
const JUMP_VELOCITY = -400.0
@onready var animation: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision: CollisionShape2D = $CollisionShape2D

func _physics_process(delta: float) -> void:
	input(delta)
	move_and_slide()

func move(delta: float, direction) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

func input(delta: float) -> void:
	var direction := Input.get_axis("left", "right")
	move(delta, direction)
	animate(direction)
	
func animate(direction) -> void:
	if direction > 0:
		animation.flip_h = false
		collision.position.x = -9.0
	elif direction < 0:
		animation.flip_h = true
		collision.position.x = 9.0
	
	if direction == 0:
		animation.play("idle")
	else:
		animation.play("walk")
