extends Node2D

var down_frequency:int=0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	down_frequency=0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func cut_leaves():
	var main=get_tree().current_scene
	get_node("../caiban").visible=true
	$Label.text="收集"
	get_node("../TextureRect").visible=false
func collect_leaves():
	get_node("../caiban").visible=false
var i=0
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:  # 左键点击
			if event.pressed:
				if down_frequency==0:
					cut_leaves()
					down_frequency+=1
				elif down_frequency==1:
					collect_leaves()
				print("hehe"+str(i))	
				i+=1
func _is_mouse_over() -> bool:
	var mouse_pos = get_global_mouse_position()
	var space_state = get_world_2d().direct_space_state
	# 创建圆形检测区域
	var circle = CircleShape2D.new()
	circle.radius = 200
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
			
