extends Sprite2D

# 四张轮子纹理（保持你的路径不变）
var textures = [
	preload("res://preface/assets/车轮_1.png"),
	preload("res://preface/assets/车轮_2.png"),
	preload("res://preface/assets/车轮_3.png"),
	preload("res://preface/assets/车轮_4.png")
]

# 动画控制（保持你的参数不变）
var frame_duration = 0.3
var timer = 0
var current_frame = 0

# 移动参数（保持你的参数不变）
var start_pos = Vector2(100, 92)
var end_pos = Vector2(-45, 95)
var move_speed = 200
var rotation_speed = -5

# 状态控制（简化版）
var is_rolling := false
signal wheel_finished  # 改了个更清晰的信号名

func _ready():
	position = start_pos
	texture = textures[0]
	# visible = false  # 根据需求决定是否初始隐藏

# 外部调用接口（关键修改！）
func start_roll():
	if is_rolling: return
	is_rolling = true
	set_process(true)  # 确保_process能运行

func _process(delta):
	if !is_rolling: return
	
	# 1. 纹理动画
	timer += delta
	if timer >= frame_duration:
		timer = 0
		current_frame = (current_frame + 1) % textures.size()
		texture = textures[current_frame]
	
	# 2. 移动和旋转
	position.x -= move_speed * delta
	rotate(rotation_speed * delta)
	
	# 3. 到达终点判断
	if position.x <= end_pos.x:
		position.x = end_pos.x
		is_rolling = false
		emit_signal("wheel_finished")
		set_process(false)  # 停止处理节省资源
