extends Area2D

var is_selected: bool = false  # 是否被选中
var is_selected1:bool=true #确定第一次鼠标点击的位置
var target_position: Vector2 #鼠标按下初始位置
var move_speed: float = 20.0
var move_direction: Vector2 = Vector2.ZERO
var cover_body :bool =false
var insect_type:String="insect_well"
var leaf_type:String="none"
var collision_shape: CollisionShape2D  # 碰撞形状引用
var detection_radius: float = 5#鼠标点击区域检测
@export var angle_variation: float = 30.0  # 碰撞后角度偏移范围 ±30度
var area_ref: Area2D = null  # 用于存储 Area2D 的引用
var is_inter_area:bool=false
# Called when the node enters the scene tree for the first time.
func _ready():
	add_to_group(insect_type)  # 所有同类物体加入同名组	
	
	
	collision_shape = $CollisionShape2D  
	#var insect_types = Array($AnimatedSprite2D.sprite_frames.get_animation_names())
	#$AnimatedSprite2D.animation = insect_types.pick_random()
	#$AnimatedSprite2D.play() 
	# 从元数据获取移动参数（如果通过 produce_insects 设置）
	if has_meta("move_speed"):
		move_speed = get_meta("move_speed")
	if has_meta("move_direction"):
		move_direction = get_meta("move_direction")
		$AnimatedSprite2D.flip_h = move_direction.x < 0
# 自主移动的碰撞检测
func custom_move_and_collide(motion: Vector2) -> void:
	var remaining = motion.length()

	for _i in 4:  # 最大尝试次数
		if remaining < 0.1: break
		
		var result = raycast(global_position, global_position + move_direction * remaining)
		if result and result.collider.is_in_group(insect_type):
			# 计算安全移动距离
			var safe_dist = global_position.distance_to(result.position) - 0.1
			global_position += move_direction * safe_dist
			remaining -= safe_dist

			# 角度偏移代替反弹（核心修改）
			var random_angle = deg_to_rad(randf_range(-angle_variation, angle_variation))
			move_direction = move_direction.rotated(random_angle)
			update_sprite_direction()
		else:
			global_position += move_direction * remaining
			break
func update_sprite_direction():
	$AnimatedSprite2D.flip_h = move_direction.x < 0
# 射线检测方法
func raycast(from: Vector2, to: Vector2) -> Dictionary:
	var query = PhysicsRayQueryParameters2D.create(from, to)
	query.collide_with_areas = true
	query.collide_with_bodies = true
	query.collision_mask = 0b0010  #检测同类所在层
	query.exclude = [self]
	return get_world_2d().direct_space_state.intersect_ray(query)

# 检查目标位置是否与其他物体重叠
func is_position_valid(pos: Vector2) -> bool:
	var params = PhysicsShapeQueryParameters2D.new()
	params.set_shape(collision_shape.shape)
	params.transform = Transform2D(0, pos)
	params.collision_mask = 0b0010
	params.exclude = [self]
	return get_world_2d().direct_space_state.intersect_shape(params).is_empty()

	# 寻找最近有效位置
func find_valid_position(base_pos: Vector2, max_attempts: int = 10) -> Vector2:
	var current_pos = base_pos
	var radius_step = 10.0  # 每次搜索半径增加10像素

	for i in max_attempts:
		if is_position_valid(current_pos):
			return current_pos
		# 螺旋扩散搜索
		var angle = randf_range(0, TAU)
		current_pos = base_pos + Vector2(cos(angle), sin(angle)) * radius_step * i
	return base_pos  # 兜底返回原始位置

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:	
	# 自主移动时检测碰撞
	if not is_selected:
		var motion = move_direction * move_speed * delta
		global_position+=motion
		if is_inter_area and area_ref != null:
		# 如果已锁定在区域内，强制限制位置
			global_position = area_ref.clamp_position(global_position)
		#custom_move_and_collide(motion)  
	# 拖动时的位置修正
	if is_selected:
		var target_pos = get_global_mouse_position()
		global_position=target_pos
		if is_selected1:
			is_selected1=false
			target_position=global_position
		#global_position = find_valid_position(target_pos)

	#if cover_body and not $eat.playing:
		#$eat.pitch_scale = 0.8  # 播放速度调整为 80%（数值越小越慢）
		##await get_tree().create_timer(2.0).timeout
		#$eat.play()
func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		cover_body=true
		body.exclude_area_check=true
		#if not $eat.playing:
			#$eat.play()
func _on_body_exited(body: Node2D) -> void:
	if body is CharacterBody2D:
		cover_body=false
		#$eat.stop()
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:  # 左键点击
			if event.pressed:
				if _is_mouse_over() :  # 检测鼠标是否点到了insect
					is_selected = true
			else:
				is_selected = false  # 鼠标抬起，停止移动	
				is_selected1=true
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
#func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	#queue_free()
