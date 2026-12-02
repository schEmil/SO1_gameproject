extends Node

@export var reaction_game : ReactionGame = null
var allow_retry : bool = true

signal missed

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("retry"):
		if not reaction_game.reaction_started and allow_retry and reaction_game.random_timer.is_stopped():
			reaction_game.start_reaction_time()
	if event.is_action_pressed("charge1"):
		if allow_retry and reaction_game.reaction_started:
			allow_retry = false
			reaction_game.stop_reaction_time()
		elif allow_retry and not reaction_game.reaction_started and not reaction_game.random_timer.is_stopped():
			missed.emit()
		
	if event.is_action_pressed("test_quit"):
		get_tree().quit()
	if event.is_action_pressed("fullscreen"):
		if DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		else:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		

func allow_retry_true():
	allow_retry = true
