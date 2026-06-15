extends Area2D
var has_triggered := false
var enter_area:bool=false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$leaf_off_y.add_to_group("sling_ok")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_entered(area: Area2D) -> void:
	if has_triggered:
		return 
	if area.is_in_group("insect_3"):
		has_triggered=true
		$".".visible=false
		enter_area=true
		$leaf_off_y.play()
		area.global_position=$CollisionShape2D.global_position
		area.enter_range=true
		area.is_selected=false
		get_tree().current_scene.insect_3_score += 1
		EvolveProcessGlobal.save_scene_state($CollisionShape2D.global_position,area.rotation,area.insect_id)
