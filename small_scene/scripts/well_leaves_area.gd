extends Area2D
var area_rect: Rect2
var label_well:String="well_leaf_area"
func _ready():
	# 获取区域的矩形范围
	var shape: RectangleShape2D =$CollisionShape2D.shape
	area_rect = Rect2($CollisionShape2D.global_position - shape.size / 2,shape.size)
# 提供一个方法用于判断坐标是否在区域内
func is_position_inside(pos: Vector2) -> bool:
	return area_rect.has_point(pos)
	# 提供一个方法用于将坐标限制在区域内
func clamp_position(pos: Vector2) -> Vector2:
	return pos.clamp(area_rect.position, area_rect.end)
func _on_body_entered(body: Node2D):
	if body is CharacterBody2D:
		body.enter_well_area=true
		if body.leaf_type=="bad":
			
			if not $leaf_off_n.playing:
				$leaf_off_n.play()
			#body.is_selected1=false
			#get_tree().current_scene.bad_score += 1
			body.global_position =body.target_position  #_find_safe_position(body.global_position)
		elif body.leaf_type=="well":
			if not $leaf_off_y.playing:
				$leaf_off_y.play()
			if  not body.is_inter:
				body.is_inter=true
				body.area_ref = self  # 将当前区域传递给物体
				get_tree().current_scene.well_score += 1	
				print("well:",get_tree().current_scene.well_score)
			#$inter_timer.start()
			body.is_enter_area=true
			body.global_position=body.enter_position

			
func _find_safe_position(unsafe_pos: Vector2) -> Vector2:
	# 根据实际需求计算安全位置（例如最近的边界点）
	var safe_pos = unsafe_pos
	var shape: RectangleShape2D = $CollisionShape2D.shape
	var area_rect = Rect2(global_position - shape.size / 2,shape.size)
	safe_pos.x = clamp(safe_pos.x, area_rect.position.x, area_rect.end.x)
	safe_pos.y = clamp(safe_pos.y, area_rect.position.y, area_rect.end.y)
	return safe_pos


func _on_body_exited(body: Node2D):
	if body is CharacterBody2D:
		pass#print("角色离开区域")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
