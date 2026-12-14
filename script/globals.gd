extends Node

var score: int = 0
var speed: int = 25

var elapsed: float = 0.0
var running: bool = true

func _process(delta):
	if running:
		elapsed += delta

func format_time() -> String:
	var total_seconds = int(elapsed)
	var minutes = floori(total_seconds / 60.0)
	var seconds = total_seconds % 60
	return "%02d:%02d" % [minutes, seconds]
