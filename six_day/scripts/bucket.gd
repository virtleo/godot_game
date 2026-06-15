extends Area2D
@export var insect_3:PackedScene
var last_body: CharacterBody2D = null 
var count_insect_3=0
var detection_radius:int =50

#var game_manager: Node2D 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#game_manager = get_tree().get_root().get_node("GameManager")  # 获取管理节点
	add_to_group("bucket")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and EvolveProcessGlobal.is_bucket_input:
		if event.button_index == MOUSE_BUTTON_LEFT:  # 左键点击
			if event.pressed:
				if EvolveProcessGlobal.is_place_5 and _is_mouse_over()and count_insect_3 <get_tree().current_scene.count_insect_3 :#_is_mouse_over_shape($CollisionShape2D)
					var mob=insect_3.instantiate()
					mob.rotation = randf_range(0, 2 * PI)  # 随机旋转角度（0 到 2π）
					mob.insect_id=count_insect_3+1				
					get_tree().current_scene.add_child(mob)	
					mob.connect("invisibility_range", get_tree().current_scene.invisibility_range)
					mob.connect("visibility_range", get_tree().current_scene.visibility_range)
					mob.is_selected=true
					mob.first_mouse=true
					#get_tree().current_scene.insect_3_score += 1
					count_insect_3+=1
					print(count_insect_3)
#func _is_mouse_over_shape(shape: CollisionShape2D) -> bool:
	#var space = shape.get_world_2d().direct_space_state
	#var query = PhysicsShapeQueryParameters2D.new()
#
	#query.shape = shape.shape
	#query.transform = shape.global_transform
	#query.collide_with_areas = true
#
	#var results = space.intersect_shape(query, 1)
	#return results.size() > 0
#func _on_body_entered(body: Node2D) -> void:
	#if body is CharacterBody2D and (body.leaf_type=="bad"||body.leaf_type=="well"):
		#if body.leaf_type=="bad":
			#print("坏叶子进框了")
			#if not $leaf_off_y.playing:
				#$leaf_off_y.play()
			#get_tree().current_scene.bad_score += 1
		#elif body.leaf_type=="well":
			#print("好叶子进框了")
			#if not $leaf_off_n.playing:
				#$leaf_off_n.play()
			#get_tree().current_scene.well_score += 1
		#body.is_inter =true
		#body.queue_free()
		#last_body=body


func _on_area_entered(area: Area2D) -> void:
	if area is Area2D and (area.insect_type=="insect_well"||area.insect_type=="insect_unwell"):
		if area.insect_type=="insect_well":
			print("insect error")
			if not $leaf_off_n.playing:
				$leaf_off_n.play()
			#body.is_selected1=false
			#get_tree().current_scene.bad_score += 1
			area.global_position =area.target_position  #_find_safe_position(body.global_position)
		elif area.insect_type=="insect_unwell":
			if not $leaf_off_y.playing:
				$leaf_off_y.play()

			get_tree().current_scene.insect_unwell_score += 1	
			print("well:",get_tree().current_scene.count_insect_unwell)
			#$inter_timer.start()
			area.queue_free()
	#坏蚕虫收集框
	if area is Area2D and (area.is_in_group("process_well")||area.is_in_group("process_bad"))and is_in_group("bucket22"):
		if area.is_in_group("process_well"):
			print("collect error")
			if not $leaf_off_n.playing:
				$leaf_off_n.play()
			#body.is_selected1=false
			#get_tree().current_scene.bad_score += 1
			area.global_position =area.target_position  #_find_safe_position(body.global_position)
		elif area.is_in_group("process_bad"):
			if not $leaf_off_y.playing:
				$leaf_off_y.play()
			EvolveProcessGlobal.collect_count_bad += 1	
			print("bad:",EvolveProcessGlobal.collect_count_bad)
			#$inter_timer.start()
			area.queue_free()	
	#好蚕虫收集区
	if area is Area2D and (area.is_in_group("process_well")||area.is_in_group("process_bad"))and is_in_group("bucket11"):
		if area.is_in_group("process_bad"):
			print("collect error")
			if not $leaf_off_n.playing:
				$leaf_off_n.play()
			#body.is_selected1=false
			#get_tree().current_scene.bad_score += 1
			area.global_position =area.target_position  #_find_safe_position(body.global_position)
		elif area.is_in_group("process_well"):
			if not $leaf_off_y.playing:
				$leaf_off_y.play()
			EvolveProcessGlobal.collect_count_well += 1	
			print("well:",EvolveProcessGlobal.collect_count_well)
			#$inter_timer.start()
			area.queue_free()			
func _is_mouse_over() -> bool:
	var mouse_pos = get_global_mouse_position()
	var space_state = get_world_2d().direct_space_state
	# 创建圆形检测区域
	var circle = CircleShape2D.new()
	circle.radius = detection_radius
	# 配置检测参数（同时检测Area和物理体）
	var query = PhysicsShapeQueryParameters2D.new()
	query.set_shape(circle)
	query.transform = Transform2D(0, mouse_pos)
	query.collide_with_areas = true
	query.collide_with_bodies = true
	query.collision_mask = 0b1111  # 检测所有层
	# 获取所有碰撞结果并按渲染层级排序
	var results = space_state.intersect_shape(query)
	var sorted_results = sort_by_z_index(results)
	# 选择最上层有效对象
	if sorted_results.size() > 0:
		return sorted_results[0].collider == self
	return false
	# 按 z_index 降序排序结果（数值越大越上层）
func sort_by_z_index(results: Array) -> Array:
	# 创建数组的副本以避免修改原始数据
	var sorted_results = results.duplicate()
	# 定义自定义排序函数
	var sort_func = func(a, b):
		if a.collider is Node2D and b.collider is Node2D:
			return a.collider.z_index > b.collider.z_index		
					# 第二优先级：场景树顺序（后添加的节点在上层）
		else:
			return a.collider.get_index() > b.collider.get_index()
		return false
	# 执行原地排序
	sorted_results.sort_custom(sort_func)
	return sorted_results
			
