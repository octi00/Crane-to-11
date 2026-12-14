extends Area2D  # or whatever your death area extends

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("building"):
		get_tree().change_scene_to_file("res://scene/game.tscn")
		# PlayTime keeps counting — automatic, nothing extra needed
