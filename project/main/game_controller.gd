class_name GameController
extends Node

var world_min = Vector2i(350, 150)
var world_max = Vector2i(800, 500)
var base_window_size = Vector2i(960, 540)

@onready var background_music = preload("res://resources/sounds/A Lonely Cherry Tree.mp3")
@onready var button_click_sound = preload("res://resources/sounds/click_effect.mp3")

@onready var main_menu = $MainMenu
@onready var main_game = $MainGame

@onready var sound_model = SoundModel.new(self, background_music)
@onready var camera_model = CameraModel.new(main_game.get_camera(), world_min, world_max)
@onready var crops_model = CropsModel.new(main_game.get_crops_animated_sprites())
@onready var resource_manager_model = ResourceManagerModel.new(main_game.get_crops_labels())
@onready var tutorial_model = TutorialModel.new(main_game.get_tutorial_nodes())

func _ready():
	_setup_config()
	_setup_connections()
	#crops_model.load_data()
	# Load the resource manager instead

func _process(delta: float):
	sound_model.process()
	camera_model.process()
	crops_model.process(delta)
	resource_manager_model.process(crops_model.resources)

	#var can_move = true
	#var perso = $MainGame/World/Map1/CharacterBody2D
	#var anim = $MainGame/World/Map1/CharacterBody2D/AnimatedSprite2D
	#var my_lambda = func (_viewport, _event, _shape_idx):
		#print("finally")
		#can_move = false
	#perso.connect("input_event", my_lambda)
	#if can_move:
		#anim.play("move_up")
		#perso.move_and_collide(Vector2i(-15, -50) * delta)
	#else:
		#print("finally")
		#anim.stop("move_up")

func _input(event: InputEvent):
	if event is InputEventMouseButton:
		_handle_mouse_button(event)
	if event is InputEventMouseMotion:
		_handle_mouse_motion(event)

func _notification(what):
	match what:
		NOTIFICATION_WM_CLOSE_REQUEST, NOTIFICATION_WM_GO_BACK_REQUEST:
			_exit()
		NOTIFICATION_CRASH:
			# TODO: Call a function to handle local save logic before leaving
			#crops_model.save_data()
			# resource manager instead
			print("Game crashed...")
			# Let the crash process continue, but we have done our cleanup

func _exit():
	# TODO: Call a model function to handle local save logic before leaving
	#crops_model.save_data()
	# resource manager instead
	print("Leaving the game...")
	get_tree().quit()

func _setup_config():
	DisplayServer.window_set_min_size(Vector2i(768, 432))
	main_game.hide_game()
	main_menu.show_menu()
	sound_model.play_background_music()

func _setup_connections():
	get_window().connect("size_changed", _handle_window_resized)

	var pressed_nodes = main_menu.get_pressed_nodes() + main_game.get_pressed_nodes()
	var input_event_nodes = main_game.get_input_event_nodes()
	var changed_nodes = main_menu.get_changed_nodes() + main_game.get_changed_nodes()
	var selected_nodes = main_menu.get_selected_nodes() + main_game.get_selected_nodes()

	for node in pressed_nodes:
		var callable = Callable(self, "_handle_button_pressed").bind(node)
		node.connect("pressed", callable)

	for node in input_event_nodes:
		var callable = Callable(self, "_handle_input_event").bind(node)
		node.connect("input_event", callable)

	for node in changed_nodes:
		var callable = Callable(self, "_handle_value_changed").bind(node)
		node.connect("value_changed", callable)

	for node in selected_nodes:
		var callable = Callable(self, "_handle_item_selected")
		node.connect("item_selected", callable)

func _handle_mouse_button(event: InputEventMouseButton):
	if main_game.is_visible():
		if event.button_index == MOUSE_BUTTON_LEFT || event.button_index == MOUSE_BUTTON_RIGHT:
			camera_model.set_dragging(event.pressed)
		if event.pressed:
			if event.button_index == MOUSE_BUTTON_WHEEL_UP:
				camera_model.zoom_in()
			if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				camera_model.zoom_out()

func _handle_mouse_motion(event: InputEventMouseMotion):
	camera_model.move_camera(event.relative)

func _handle_window_resized():
	var max_proportion = Util.max_proportion(base_window_size, get_window().size)
	camera_model.set_zoom_factor(max_proportion)

func _handle_button_pressed(node: Node):
	match node.name:
		"StartButton":
			main_menu.hide_menu()
			main_game.show_game()
		"SettingsButton":
			main_menu.show_settings()
		"BackSettingsButton":
			main_menu.hide_settings()
		"QuitButton":
			_exit()
		"HUDSettingsButton":
			main_game.show_settings()
		"ConvertButton":
			var gold_gained = resource_manager_model.convert_resources_to_gold()
			var gold_label = main_game.get_node("UI/HUD/HBoxContainer/GoldLabel")
			gold_label.text = str(resource_manager_model.get_gold())
		"TomatoSeed":
			var crop_index = crops_model.current_selected_index
			crops_model.play_animation("grow_wheat", 0.0)
			main_game.hide_crop_button(crop_index)
			main_game.show_crop_animated(crop_index)
			main_game.hide_crop_type_selector()
			tutorial_model.next_tutorial_step()
		"CarrotSeed":
			var crop_index = crops_model.current_selected_index
			crops_model.play_animation("grow_wheat", 0.0)
			main_game.hide_crop_button(crop_index)
			main_game.show_crop_animated(crop_index)
			main_game.hide_crop_type_selector()
			tutorial_model.next_tutorial_step()
		"PotatoSeed":
			var crop_index = crops_model.current_selected_index
			crops_model.play_animation("grow_wheat", 0.0)
			main_game.hide_crop_button(crop_index)
			main_game.show_crop_animated(crop_index)
			main_game.hide_crop_type_selector()
			tutorial_model.next_tutorial_step()
		"CropTextureButton":
			var crop_index = int(node.get_parent().name.substr("CropComponent".length()))
			crops_model.current_selected_index = crop_index
			main_game.show_crop_type_selector()
		_:
			print("Not supported")

	sound_model.play_sound_effect(button_click_sound)

func _handle_input_event(_viewport, event, _shape_idx, node: Node):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		if node.name == "Farmhouse":
			main_game.show_farmhouse_menu()
			sound_model.play_sound_effect(button_click_sound)
		if node.name.begins_with("CropComponent"):
			var crop_index = int(node.name.substr("CropComponent".length()))
			if crops_model.apply_crop_selected(crop_index):
				tutorial_model.next_tutorial_step()

func _handle_value_changed(value: float, node: Node):
	match node.name:
		"HSliderBackground":
			sound_model.set_background_bus_volume(linear_to_db(value))
		"HSliderEffects":
			sound_model.set_effects_bus_volume(linear_to_db(value))

func _temp_get_item_name_from_index(index: int) -> String:
	var item_name = "en"
	match index:
		0:
			item_name = "en"
		1:
			item_name = "ro"
		2:
			item_name = "fr"
	return item_name

func _handle_item_selected(index: int):
	Util.change_language(_temp_get_item_name_from_index(index))
