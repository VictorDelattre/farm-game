class_name CameraModel

var _camera: Camera2D
var _world_min: Vector2i
var _world_max: Vector2i
var _zoom_dest: Vector2 = Vector2(1., 1.)
var _zoom_speed: Vector2 = Vector2(.2, .2)
var _zoom_min: Vector2 = Vector2(.800001, .800001)
var _zoom_max: Vector2 = Vector2(2., 2.)
var _last_zoom_dest: Vector2 = _zoom_dest

var _is_dragging: bool = false
var _zoom_factor: float = 1.

func _init(camera: Camera2D, world_min: Vector2i, world_max: Vector2i):
	_camera = camera
	_world_min = world_min
	_world_max = world_max

func set_dragging(is_dragging: bool):
	_is_dragging = is_dragging

func set_zoom_factor(zoom_factor: float):
	_zoom_factor = zoom_factor
	_zoom_dest = _last_zoom_dest * _zoom_factor

func process():
	_camera.zoom = lerp(_camera.zoom, _zoom_dest, .2)

func move_camera(relative: Vector2) -> void:
	if _is_dragging:
		var zoom_delta = Vector2(1., 1.) / _camera.zoom
		var new_position = _camera.position - (relative * zoom_delta)

		# Work in progress
		new_position.x = clamp(new_position.x, _world_min.x / _zoom_dest.x, _world_max.x * _zoom_dest.x)
		new_position.y = clamp(new_position.y, _world_min.y / _zoom_dest.y, _world_max.y * _zoom_dest.y)

		_camera.position = new_position

func zoom_in() -> void:
	if _zoom_dest < (_zoom_max * _zoom_factor):
		_zoom_dest += _zoom_speed
		_last_zoom_dest = _zoom_dest

func zoom_out() -> void:
	if _zoom_dest > (_zoom_min * _zoom_factor):
		_zoom_dest -= _zoom_speed
		_last_zoom_dest = _zoom_dest
