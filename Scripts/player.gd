extends CharacterBody2D

const SPEED = 200.0
const TILE_SIZE = 16.0

var target_position: Vector2
var moving: bool = false

func _ready():
	target_position = position

func _physics_process(_d):
	if moving:
		velocity = (target_position - position).normalized() * SPEED
		move_and_slide()

		if position.distance_to(target_position) < 1:
			position = target_position
			velocity = Vector2.ZERO
			moving = false

	else:
		var direction = Vector2.ZERO

		if Input.is_action_pressed("ui_right") or Input.is_action_pressed("move_right"):
			direction.x = 1
		elif Input.is_action_pressed("ui_left") or Input.is_action_pressed("move_left"):
			direction.x = -1
		elif Input.is_action_pressed("ui_down") or Input.is_action_pressed("move_down"):
			direction.y = 1
		elif Input.is_action_pressed("ui_up") or Input.is_action_pressed("move_up"):
			direction.y = -1

		if direction != Vector2.ZERO:
			var new_position = position + direction * TILE_SIZE
			if !test_move(transform, direction * TILE_SIZE):
				target_position = new_position
				moving = true
