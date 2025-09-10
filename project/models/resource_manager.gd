class_name ResourceManagerModel

var _resources: Dictionary = {
	Util.CropType.DEFAULT: 0,
	Util.CropType.WHEAT: 0,
	Util.CropType.CARROT: 0,
	Util.CropType.COW: 0,
	Util.CropType.CHICKEN: 0,
	Util.CropType.PIG: 0
}
var _labels: Dictionary = {
	"label_wheat": Label,
	"label_carrot": Label,
	"label_cow": Label,
	"label_chicken": Label,
	"label_pig": Label
}

var _gold: int = 0

func _init(labels: Dictionary):
	_labels = labels

func process(resources: Dictionary):
	_resources = resources
	_update_labels()

func _update_labels():
	for crop_type in _resources.keys():
		var crop_name = Util.convert_to_crop_name(crop_type)
		var label_key = "label_" + crop_name
		if _labels.has(label_key):
			var label = _labels[label_key]
			label.text = str(_resources[crop_type])

func convert_resources_to_gold() -> int:
	var total_resources = 0
	for crop_type in _resources.keys():
		total_resources += _resources[crop_type]
		_resources[crop_type] = 0  # Reset each resource to zero
	_gold += total_resources
	return total_resources  # Return the gold amount gained from conversion

func get_gold() -> int:
	return _gold
