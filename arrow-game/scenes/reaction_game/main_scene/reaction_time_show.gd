extends Label
@export var reaction_game : ReactionGame

func _process(delta: float) -> void:
	text = "REACTION TIME:\n"+ str(reaction_game.reaction_time)
