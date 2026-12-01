extends Control
class_name ReactionGame
@export var random_timer : Timer = null
@export var max_time : float = 5.0
@export var min_time : float = 1.0


var reaction_time : float = 0.0

var reaction_started : bool = false

signal rand_timer_started
signal react_started
signal react_ended(_reaction_time : float)

func _ready() -> void:
	random_timer.timeout.connect(on_rand_timer_timeout)

func start_reaction_time():
	reaction_time = 0.0
	reaction_started = false
	if  not random_timer.is_stopped():
		random_timer.stop()
	random_timer.wait_time = randf_range(min_time,max_time)
	random_timer.start()
	rand_timer_started.emit()
	print("reaction")

func _process(delta: float) -> void:
	if reaction_started:
		reaction_time += delta
	

func on_rand_timer_timeout():
	reaction_started = true
	reaction_time = 0.0
	react_started.emit()
	print("act_reaction")

func stop_reaction_time():
	reaction_started = false
	react_ended.emit(reaction_time)
	print("reaction_stopped")
