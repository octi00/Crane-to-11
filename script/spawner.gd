extends Node

var load_building = preload("res://scene/building.tscn")
@onready var timer: Timer = $Timer

func _on_timer_timeout() -> void:
	# Only spawn if there isn't already a building waiting to be dropped
	if has_building():
		return
	var b = load_building.instantiate()
	add_child(b)
	# Don't restart the timer here — the main scene restarts it after a drop
	Globals.score+=1 
	
	if Globals.score in [9, 10]:
		Globals.speed += 25
	
	if Globals.score in [5, 6, 7, 8]:
		Globals.speed += 15
	elif Globals.score in [1, 2, 3, 4]:
		Globals.speed +=5
	
	if Globals.score in [9]:
		timer.wait_time=2
	elif Globals.score in [10]:
		timer.wait_time=.1
		
		
func has_building() -> bool:
	for c in get_children():
		if c.is_in_group("building"):
			return true
	return false
