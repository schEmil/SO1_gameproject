extends Node

@export var top_500_lb_path : StringName = "user://top_500.tres"

var top_500_leaderboard : PackedStringArray = []

func add_entry_to_leaderboard(player_name : StringName, score : int,color : Color = Color.WHITE):
	var updated_score : int = score
	var found_entry_ind : int = 0
	
	var is_highscore : bool = false
	var already_on_board : bool = false
	
	var top_500_fixed : bool = false
	
	for entry_num : int in range(top_500_leaderboard.size()):
		var entry : String = top_500_leaderboard[entry_num]
		if entry.contains(player_name):
			already_on_board = true
			found_entry_ind = entry_num
			var entry_parts : PackedStringArray = entry.split(",")
			var enttry_score : int = int(entry_parts[1])
			if not enttry_score < score:
				updated_score = enttry_score
			else:
				is_highscore = true
	
	if already_on_board:
		if not is_highscore:
			top_500_leaderboard[found_entry_ind] = make_leaderboard_entry_string(player_name,updated_score,color)
			top_500_fixed = true
		else:
			top_500_leaderboard.remove_at(found_entry_ind)
			top_500_fixed = false
	
	if not top_500_fixed:
		if top_500_leaderboard.size() == 0:
			top_500_leaderboard.insert(0,make_leaderboard_entry_string(player_name,updated_score,color))
		else:
			for entry_num : int in range(top_500_leaderboard.size()):
				var entry : String = top_500_leaderboard[entry_num]
				var entry_points : int = int(entry.get_slice(",",1))
				if updated_score > entry_points:
					top_500_leaderboard.insert(entry_num,make_leaderboard_entry_string(player_name,updated_score,color))
					top_500_fixed = true
					break
			if not top_500_fixed:
				top_500_leaderboard.append(make_leaderboard_entry_string(player_name,updated_score,color))
		
	
	pass

func make_leaderboard_entry_string(player_name : StringName, score : int,color : Color = Color.WHITE):
	return player_name+","+str(score)+","+color.to_html(false)


func _init() -> void:
	load_leaderboards()

func save_leaderboards():
	
	DirAccess.remove_absolute(top_500_lb_path)
	var file := FileAccess.open(top_500_lb_path,FileAccess.WRITE)
	file.store_var(top_500_leaderboard.size())
	for entry in top_500_leaderboard:
		file.store_var(entry)
	file.close()
	file = null
	print("saved")
	

func load_leaderboards():
	print("loading")
	#if DirAccess.dir_exists_absolute(top_500_lb_path):
	if true:
		var loading_leaderboard : PackedStringArray = []
		var file : FileAccess = FileAccess.open(top_500_lb_path,FileAccess.READ)
		if file:
			var entries : int = file.get_var()
			for entry in range(entries):
				loading_leaderboard.append(file.get_var())
			file.close()
		file = null
		top_500_leaderboard = loading_leaderboard
		print("top_500_leaderboard: \n" + str(loading_leaderboard))
	
	

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("test_save"):
		var rand_name : String = ["pp","poopoo","AAAHHH","other","kwote","plingo","dingus","uh-oh","huh","alright"].pick_random()
		var rand_points : int = randi_range(0,999)
		var rand_color : Color  = Color.BLUE
		rand_color.h = randf_range(0.0,1.0)
		
		add_entry_to_leaderboard(rand_name,rand_points,rand_color)
		save_leaderboards()
		print("changed: "+rand_name+ " " + str(rand_points) +" "+ rand_color.to_html(false))
	elif event.is_action_pressed("test_load"):
		load_leaderboards()
