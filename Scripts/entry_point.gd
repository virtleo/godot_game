class_name Entrypoint
extends Marker2D
@export var lr:=Player.LR.RIGHT
func _ready()->void:
	add_to_group("entry_points")
