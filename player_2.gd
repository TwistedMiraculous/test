extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -800.0

@export var fireball_scene: PackedScene
@export var fire_offset: Vector2 = Vector2(20, 0) # How far in front fireball spawns
var facing_direction: Vector2 = Vector2.RIGHT # Default facing right

func _physics_process(delta: float) -> void:
	# Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	# Jumping
	if Input.is_action_just_pressed("up") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		
	# Horizontal movement
	var direction := Input.get_axis("leftt", "rightt")
	if direction != 0:
		velocity.x = direction * SPEED
		facing_direction = Vector2(direction, 0) # update facing direction
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
				
	move_and_slide()
