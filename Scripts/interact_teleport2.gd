class_name Teleport
extends Interactable

@export_file("*.tscn") var path: String
func interact()->void:
	super()
	Game.into_plane(path)
	
