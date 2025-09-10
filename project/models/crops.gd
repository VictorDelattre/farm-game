class_name CropsModel

#const DATA_PATH = "user://crop_data.save"

var _crops: Array[CropModel]
var resources: Dictionary = {
	Util.CropType.DEFAULT: 0,
	Util.CropType.WHEAT: 0,
	Util.CropType.CARROT: 0,
	Util.CropType.COW: 0,
	Util.CropType.CHICKEN: 0,
	Util.CropType.PIG: 0
}

var current_selected_index: int

func _init(animated_sprites: Array[AnimatedSprite2D]):
	for animated_sprite in animated_sprites:
		_crops.append(CropModel.new(animated_sprite))

func process(delta: float):
	for crop in _crops:
		crop.process(delta)

func apply_crop_selected(crop_index: int) -> bool:
	current_selected_index = crop_index
	var current_crop = _crops[current_selected_index]
	if current_crop.is_waiting():
		resources[current_crop.crop_type] += 1
		current_crop.reset_animation()
		return true
	return false

func play_animation(animation_name: String, speed: float = 1.):
	var current_crop = _crops[current_selected_index]
	current_crop.play_animation(animation_name, speed)
	current_crop.crop_type = Util.convert_to_crop_type(animation_name)

#func save_data():
	#var data = {
		#"resources": resources,
		#"crops": []
	#}
#
	#for crop in _crops:
		#data["crops"].append({
			#"crop_type": crop.crop_type,
			#"frame": crop._frame,
			#"progress": crop._progress
		#})
#
	#Util.save_data(DATA_PATH, data)
#
#func load_data():
	#var data = Util.load_data(DATA_PATH)
#
	#resources = data.get("resources", 0)
	#var crops_data = data.get("crops", [])
	#for i in range(min(crops_data.size(), _crops.size())):
		#var crop_data = crops_data[i]
		#var crop = _crops[i]
		#crop.crop_type = crop_data.get("crop_type", false)
		#crop._frame = crop_data.get("frame", 0)
		#crop._progress = crop_data.get("progress", 0)
		#crop._animated_sprite.set_frame(crop._frame)
		#if crop.crop_type != Util.CropType.DEFAULT:
			#crop._can_process = true
