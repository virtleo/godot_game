extends CharacterBody2D

var is_inter: bool = false
var target_position: Vector2#确定第一次鼠标点击的位置
var area_ref: Area2D = null  # 用于存储 Area2D 的引用
var is_selected: bool = false  # 是否被选中
var is_selected1:bool=true #确定第一次鼠标点击的位置
var is_enter_area:bool=false#确定进入区域后的位置
var enter_position:Vector2#进入后的位置
var leaf_type:String="well"
var detection_radius: float = 5#鼠标点击区域检测
@export var exclude_area_check: bool = false  # 默认包含区域检查
var enter_bad_area:bool=false
var enter_well_area:bool=false
var exited_area:bool =false
#@onready var parent = get_node("res://scripts/GameManage") 
func _ready() -> void:
	var mob_types = Array($AnimatedSprite2D.sprite_frames.get_animation_names())
	$AnimatedSprite2D.animation = mob_types.pick_random()
	# 在场景树中查找 Area2D（确保它存在）
	area_ref = get_parent().find_child("Area2D", true, false)  

func _process(delta: float) -> void:
	if is_selected:
		global_position = get_global_mouse_position()  # 让叶子跟随鼠标
		if is_selected1:
			is_selected1=false
			target_position=global_position
			print(target_position)
	else :
		if !enter_bad_area and !enter_well_area and exited_area:
			global_position=target_position
			exited_area=false
	if is_enter_area and area_ref != null:
		# 如果已锁定在区域内，强制限制位置
		global_position = area_ref.clamp_position(global_position)
		if !is_selected and is_inter:#鼠标抬起+在里面
			enter_position=global_position

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:  # 左键点击
			if event.pressed:
				 # 动态判断是否包含区域检查条件
				var valid_click = _is_mouse_over()
				if not exclude_area_check:
					valid_click = valid_click and !is_enter_area
				if valid_click:
					is_selected = true
			else:
				is_selected = false  # 鼠标抬起，停止移动
				is_selected1=true

				
				# 只有当叶子释放在 Area2D 内时，才调用 _on_body_entered
				#if area_ref and area_ref.overlaps_body(self):  
					#area_ref._on_body_entered(self)  # 触发 Area2D 事件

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
		else:
			return a.collider.get_index() > b.collider.get_index()
		return false

	# 执行原地排序
	sorted_results.sort_custom(sort_func)
	return sorted_results
