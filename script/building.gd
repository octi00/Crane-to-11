extends RigidBody2D

@onready var landing: AudioStreamPlayer2D = $landing

var tracking: bool = true
func _ready():
	add_to_group("building")
	
func _physics_process(_delta: float) -> void:
	freeze = tracking




func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is RigidBody2D :
		landing.play()
