class_name Util

enum CropType {
	DEFAULT,
	WHEAT,
	CARROT,
	COW,
	CHICKEN,
	PIG
}

static func convert_to_crop_type(crop_name: String) -> CropType:
	match crop_name.split("_")[-1].to_upper():
		"WHEAT":
			return CropType.WHEAT
		"CARROT":
			return CropType.CARROT
		"COW":
			return CropType.COW
		"CHICKEN":
			return CropType.CHICKEN
		"PIG":
			return CropType.PIG
		_, "DEFAULT":
			return CropType.DEFAULT

static func convert_to_crop_name(crop_type: CropType) -> String:
	match crop_type:
		CropType.WHEAT:
			return "wheat"
		CropType.CARROT:
			return "carrot"
		CropType.COW:
			return "cow"
		CropType.CHICKEN:
			return "chicken"
		CropType.PIG:
			return "pig"
		_, CropType.DEFAULT:
			return "default"

static func set_visibility(node: Node, value: bool):
	node.visible = value

static func change_language(language_code: String):
	TranslationServer.set_locale(language_code)
	print("language changed to: ", language_code)

static func max_proportion(vec1: Vector2i, vec2: Vector2i) -> float:
	# Calculate the proportions for x and y
	var proportion_x = float(vec2.x) / vec1.x
	var proportion_y = float(vec2.y) / vec1.y

	# Return the smaller proportion
	return min(proportion_x, proportion_y)

static func save_data(path: String, data: Dictionary):
	var file = FileAccess.open(path, FileAccess.WRITE)
	var json_string = JSON.stringify(data)
	file.store_line(json_string)

static func load_data(path: String) -> Dictionary:
	var data = {}
	if not FileAccess.file_exists(path):
		return data
	var file = FileAccess.open(path, FileAccess.READ)
	while file.get_position() < file.get_length():
		var json_string = file.get_line()
		
		# Creates the helper class to interact with JSON
		var json = JSON.new()

		# Check if there is any error while parsing the JSON string, skip in case of failure
		var parse_result = json.parse(json_string)
		if not parse_result == OK:
			print("JSON Parse Error: ", json.get_error_message(), " in ", json_string, " at line ", json.get_error_line())
			continue

		# Get the data from the JSON object
		data = json.get_data()
	return data
