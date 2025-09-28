extends Area2D

@export var speed: float = 400
@export var damage: int = 10
var direction: Vector2 = Vector2.RIGHT

func _ready():
	$Timer.start()
	connect("body_entered", Callable(self, "_on_body_entered"))

func _process(delta):
	position += direction * speed * delta

func _on_body_entered(body):
	if body.is_in_group("enemies") or body.is_in_group("players"): 
		if body.has_method("take_damage"):
			body.take_damage(damage)
		queue_free()
	elif body.is_in_group("walls"): # if you use a "walls" group
		queue_free()
	else:
		# If you just want it to disappear on ANY collision
		queue_free()

func _on_Timer_timeout():
	queue_free()
