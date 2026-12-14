extends AnimatableBody2D

var direction: int = 1

func _physics_process(delta: float) -> void:
	if position.x >= 20:
		direction = -1
	elif position.x <= -20:
		direction = 1

	position.x += direction * Globals.speed * delta
