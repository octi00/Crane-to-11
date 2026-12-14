extends Node2D

@onready var blocks_2: Node = $blocks2
@onready var hook: AnimatableBody2D = $hook
@onready var blocks: Node = $blocks
@onready var spawner_2: Node2D = $hook/spawner2
@onready var timer: Timer = $hook/spawner2/Timer
@onready var label_score: Label = $Label




func _ready() -> void:
	Globals.score=0
	Globals.speed=25
	
func _physics_process(_delta: float) -> void:
	#print(str(Globals.speed))
	#print(str(Globals.speed))
	label_score.text = str(Globals.score)
	if Input.is_action_just_pressed("action"):
		drop_current_building()
	
func drop_current_building() -> void:
	# 1) Look for the building sitting directly under hook (the starter one)
	var b = first_building_child(hook)
	if b:
		b.reparent(blocks)
		b.tracking = false
		timer.start()      # queue up the next one from the spawner
		return

	# 2) Otherwise look for the building the spawner queued up
	b = first_building_child(spawner_2)
	if b:
		b.reparent(blocks_2)
		b.tracking = false
		timer.start()       # queue up the next one
		return
	

func first_building_child(parent: Node) -> Node:
	for c in parent.get_children():
		if c.is_in_group("building"):
			return c
	return null 


func _process(_delta: float) -> void:
	
	if Globals.score==11:
		Globals.running=false
		get_tree().change_scene_to_file("res://scene/winn screen.tscn")
