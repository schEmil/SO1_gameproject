extends Node
class_name BowChargeInput

@export var charge_input_action : String = "charge1"
@export var input_press : bool = false

@export var charge_speed_a_sec : float = 10.0
@export var charge_max : float = 20.0
@export var charge_min : float = 0.0
@export var charge_curve : Curve
@export var charge_cooldown : float = 0.0
var cur_charge_cool : float = 0.0

var charge_started : bool = false

var cur_charge : float = 0.0 :
	get():
		var val : float = act_cur_charge
		if charge_curve:
			val = charge_curve.sample((val-charge_min)/charge_max)*charge_max+charge_min
		return clamp(val,charge_min,charge_max)

var act_cur_charge : float = 0.0 : 
	set(val):
		act_cur_charge = clamp(val,charge_min,charge_max)
		



var charging : bool = false :
	get():
		return ((not Input.is_action_pressed(charge_input_action) and not input_press) or ( Input.is_action_pressed(charge_input_action) and  input_press)) and charge_started

signal started_charging(charge_am : float)
signal stopped_charging(charge_am : float)



func _process(delta: float) -> void:
	if charging:
		act_cur_charge += charge_speed_a_sec*delta
	if cur_charge_cool > 0.0:
		cur_charge_cool -= delta

func _input(event: InputEvent) -> void:
	if event.is_action_released(charge_input_action):
		if not input_press:
			start_charge()
		else:
			stop_charge()
	elif event.is_action_pressed(charge_input_action):
		if not input_press:
			stop_charge()
		else:
			start_charge()

func start_charge():
	if cur_charge_cool > 0.0:
		return
	charge_started = true
	act_cur_charge = charge_min
	started_charging.emit(cur_charge)
	print("charge_start: "+str(cur_charge))
	pass

func stop_charge():
	if not charge_started:
		return
	charge_started = false
	cur_charge_cool = charge_cooldown
	stopped_charging.emit(cur_charge)
	print("charge_stop: "+str(cur_charge))
	#cur_charge = charge_min
	
	pass
