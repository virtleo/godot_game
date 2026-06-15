# 在 ButtonContainer 的父节点脚本中添加：
extends CanvasLayer

func _ready():
	# 确保UI不被摄像机影响
	add_to_group("ui")
	#self.top_level = true  # 关键！脱离摄像机控制
