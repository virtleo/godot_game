extends Area2D
signal visibility_range(insect_id:int)
signal invisibility_range(insect_id:int)
var insect_type:String="insect_3"
# Called when the node enters the scene tree for the first time.
var is_selected: bool = false  # 是否被选中
var is_selected1:bool=true #确定第一次鼠标点击的位置
var target_position: Vector2 #鼠标按下初始位置
var area_ref: Area2D = null  # 用于存储 Area2D 的引用
var is_inter_area:bool=false
var detection_radius: float = 5#鼠标点击区域检测
var insect_id:int
var first_mouse:bool=false
var enter_range:bool=false
# Called when the node enters the scene tree for the first time.
func _ready():
	$insect_3.animation="insect_3"
	add_to_group(insect_type)  # 所有同类物体加入同名组	
	$insect_3.play()  # 显式播放

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:	
	# 拖动时的位置修正
	if is_selected  :
		var target_pos = get_global_mouse_position()
		global_position=target_pos
		if first_mouse:
			emit_signal("visibility_range",insect_id) 
			first_mouse=false
		#var main_scene_area = get_tree().current_scene.get_node("range") 		
		if is_selected1:
			is_selected1=false
			target_position=global_position
		#global_position = find_valid_position(target_pos)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:  # 左键点击
			if event.pressed:
				if _is_mouse_over() and not enter_range:  # 检测鼠标是否点到了insect
					is_selected = true
					emit_signal("visibility_range",insect_id) 
			else:
				is_selected = false  # 鼠标抬起，停止移动	
				is_selected1=true
				emit_signal("invisibility_range",insect_id)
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
