class_name TutorialModel

var _animated_arrow: AnimatedSprite2D
var _texture_rect: TextureRect
var _text_label: RichTextLabel
var _tutorial_steps_array: Array[Dictionary] = [
	{
		"marker": null,
		"tutorial_message": "TUTORIAL_STEP_1"
	},
	{
		"marker": null,
		"tutorial_message": "TUTORIAL_STEP_2"
	},
	{
		"marker": null,
		"tutorial_message": "TUTORIAL_STEP_3"
	},
]

var _current_step: int = 0

func _init(tutorial_nodes: Dictionary):
	_animated_arrow = tutorial_nodes["animated_arrow"]
	_texture_rect = tutorial_nodes["texture_rect"]
	_text_label = tutorial_nodes["text_label"]

	var position_markers = tutorial_nodes["markers"]
	for i in position_markers.size():
		_tutorial_steps_array[i]["marker"] = position_markers[i]

	_apply_current_step()

# Plays the next tutorial step
func next_tutorial_step():
	if _current_step < _tutorial_steps_array.size() - 1:
		_current_step += 1
		_apply_current_step()
	else:
		print("Index out of range: ", _current_step + 1)

# Plays the previous tutorial step
func prev_tutorial_step():
	if _current_step > 0:
		_current_step -= 1
		_apply_current_step()
	else:
		print("Index out of range: ", _current_step - 1)

# Function to apply the tutorial step
func _apply_current_step():
	var step = _tutorial_steps_array[_current_step]
	_animated_arrow.position = step["marker"].position
	_animated_arrow.rotation = step["marker"].rotation
	_text_label.text = step["tutorial_message"]
