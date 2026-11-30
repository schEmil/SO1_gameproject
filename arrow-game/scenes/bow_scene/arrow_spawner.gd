extends Node3D
class_name ArrowSpawner

@export var spawner_tags : Array[String] = []
@export var arrow_scene : PackedScene = preload("res://scenes/arrow_scene/arrow.tscn")
@export var speed : float = 10.0
var arrow_history : Array[ArrowBody3D] = []

func spawn_arrow(arrow_speed : float = speed):
	var arrow_inst : ArrowBody3D = arrow_scene.instantiate()
	arrow_inst.ready.connect(BowGlobal.arrow_fired.emit.bindv([arrow_inst]))
	arrow_history.insert(0,arrow_inst)
	if arrow_history.size() > 4:
		arrow_history.resize(4)
	
	add_child(arrow_inst)
	arrow_inst.velocity = global_basis.y.normalized()*arrow_speed
	
	
