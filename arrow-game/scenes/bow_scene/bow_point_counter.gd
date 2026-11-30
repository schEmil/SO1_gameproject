extends Node
class_name BowPointCounter

@export var connected_arrow_spawner : ArrowSpawner
@export var point_counter_id : int = 0
var cur_points : int = 0 :
	set(val):
		if not val == cur_points:
			var v_bef : int = cur_points
			cur_points = val
			cur_points_changed.emit(v_bef,cur_points)
		
	

signal cur_points_changed(from : int,to : int)


func _init() -> void:
	add_to_group("point_counter")
	BowGlobal.target_hit.connect(on_target_hit)

func on_target_hit(target : Target,hit_by : ArrowBody3D,points : float):
	if connected_arrow_spawner.arrow_history.has(hit_by):
		cur_points += points
	
