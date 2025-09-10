class_name CropModel

var _animated_sprite: AnimatedSprite2D

var _can_process: bool = false
var _frame: int = 0
var _frame_max: int
var _progress: float = 0.
var _progress_max: int

var crop_type: Util.CropType = Util.CropType.DEFAULT

func _init(animated_sprite: AnimatedSprite2D, frame_max: int = 3, progress_max: int = 1):
	_animated_sprite = animated_sprite
	_frame_max = frame_max
	_progress_max = progress_max

func process(delta: float):
	if _can_process:
		_progress += delta
		_progress_animation()

func is_waiting() -> bool:
	return not _can_process

func play_animation(animation: String, speed: float = 1.):
	_animated_sprite.play(animation, speed)
	_can_process = true

func reset_animation():
	_frame = 0
	_progress = 0.
	_animated_sprite.set_frame(_frame)
	_can_process = true

func _progress_animation():
	if _progress >= _progress_max:
		_frame += 1
		_progress = 0.
		_set_next_frame()

func _set_next_frame():
	if _frame > _frame_max:
		_frame = _frame_max
		_can_process = false
	else:
		_animated_sprite.set_frame(_frame)
