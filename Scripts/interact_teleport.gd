extends Interactable

@export_file("*.tscn") var path: String
@export var entry_point :String
func interact()->void:
	super()
	Game.into_game(path,entry_point)
