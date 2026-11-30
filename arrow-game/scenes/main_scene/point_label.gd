extends Label

@export var point_counter_id : int = 0
var point_counter : BowPointCounter

func _ready() -> void:
	connect_to_point_conter()

func connect_to_point_conter():
	if not point_counter:
		for p_c : BowPointCounter in get_tree().get_nodes_in_group("point_counter"):
			if p_c.point_counter_id ==point_counter_id:
				point_counter = p_c
				point_counter.cur_points_changed.connect(on_points_changed)
				break

func on_points_changed(from : int, to : int):
	text = "POINTS: "+str(to)
	
