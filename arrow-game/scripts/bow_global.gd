extends Node

signal arrow_fired(arrow : ArrowBody3D)

signal arrow_hit_something(arrow : ArrowBody3D,hit_thing : Node3D, point : Vector3,normal : Vector3)

signal target_hit(target : Target,hit_by : ArrowBody3D,points : float)

signal bow_charge_started(bow_tags : Array[String])



## only for testing
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("reset"):
		get_tree().reload_current_scene()
	if event.is_action_pressed("test_quit"):
		get_tree().quit()
