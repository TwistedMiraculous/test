extends Area2D

# Called when a body enters the door's collision area
func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"): # only the player can trigger it
		get_tree().quit()
