#全局脚本
extends Node
var save_angle_range = {}    # 新增场景持久化数据
var scene_number:int =1
var count_well=0
var count_bad=0
var collect_count_well=0
var collect_count_bad=0
var is_bucket_input=true
var is_taked_5:bool=false
var is_place_5 :bool =false
var is_part_6:bool=false
# 在全局单例中添加场景状态方法
func save_scene_state(positon: Vector2, angle,id:int):
	save_angle_range[positon] = [id, angle] 
	print(save_angle_range)
func load_scene_state(position:Vector2) :
	print(position)
	return save_angle_range.get(position)
