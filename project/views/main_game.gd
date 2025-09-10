class_name MainGameView
extends Node

func show_game():
	show_world()
	show_UI()
	show_HUD()

func hide_game():
	hide_world()
	hide_UI()
	hide_HUD()
	hide_crop_type_selector()
	hide_settings()
	hide_farmhouse_menu()

func show_world():
	Util.set_visibility($World, true)

func hide_world():
	Util.set_visibility($World, false)

func show_UI():
	Util.set_visibility($UI, true)

func hide_UI():
	Util.set_visibility($UI, false)

func show_HUD():
	Util.set_visibility($UI/HUD, true)

func hide_HUD():
	Util.set_visibility($UI/HUD, false)

func show_crop_type_selector():
	hide_settings()
	hide_farmhouse_menu()
	Util.set_visibility($UI/CropTypeSelectorPanel, true)

func hide_crop_type_selector():
	Util.set_visibility($UI/CropTypeSelectorPanel, false)

func show_settings():
	hide_crop_type_selector()
	hide_farmhouse_menu()
	Util.set_visibility($UI/SettingsPanel, true)

func hide_settings():
	Util.set_visibility($UI/SettingsPanel, false)

func show_farmhouse_menu():
	hide_crop_type_selector()
	hide_settings()
	Util.set_visibility($UI/FarmhousePanel, true)

func hide_farmhouse_menu():
	Util.set_visibility($UI/FarmhousePanel, false)

func show_tutorial():
	Util.set_visibility($UI/TextureRect, true)
	Util.set_visibility($World/Map1/AnimatedArrow, true)
	# Get current map based on world?
	var children = $World/Map1.get_children()
	for child in children:
		if child.name.begins_with("TutorialPosition"):
			Util.set_visibility(child, true)

func hide_tutorial():
	Util.set_visibility($UI/TextureRect, false)
	Util.set_visibility($World/Map1/AnimatedArrow, false)
	# Get current map based on world?
	var children = $World/Map1.get_children()
	for child in children:
		if child.name.begins_with("TutorialPosition"):
			Util.set_visibility(child, false)

func show_crop_button(index: int):
	var node = "CropComponent" + str(index)
	Util.set_visibility($World/Map1.get_node(node).get_node("CropTextureButton"), true)

func hide_crop_button(index: int):
	var node = "CropComponent" + str(index)
	Util.set_visibility($World/Map1.get_node(node).get_node("CropTextureButton"), false)

func show_crop_animated(index: int):
	var node = "CropComponent" + str(index)
	Util.set_visibility($World/Map1.get_node(node).get_node("AnimatedSprite2D"), true)

func hide_crop_animated(index: int):
	var node = "CropComponent" + str(index)
	Util.set_visibility($World/Map1.get_node(node).get_node("AnimatedSprite2D"), false)

func is_visible() -> bool:
	return $World.is_visible_in_tree()

func get_camera() -> Camera2D:
	return $Camera2D

func get_crops_labels() -> Dictionary:
	return {
		"label_wheat": $UI/FarmhousePanel/VBoxContainer/HBoxContainer/HBoxContainer/WheatLabel,
		"label_carrot":  $UI/FarmhousePanel/VBoxContainer/HBoxContainer/HBoxContainer2/CarrotLabel,
		"label_cow":  $UI/FarmhousePanel/VBoxContainer/HBoxContainer/HBoxContainer3/CowLabel,
		"label_chicken":  $UI/FarmhousePanel/VBoxContainer/HBoxContainer/HBoxContainer4/ChickenLabel,
		"label_pig":  $UI/FarmhousePanel/VBoxContainer/HBoxContainer/HBoxContainer5/PigLabel
	}

func get_crops_animated_sprites() -> Array[AnimatedSprite2D]:
	var crops_animated_sprites: Array[AnimatedSprite2D] = []
	# Get current map based on world?
	var children = $World/Map1.get_children()
	for child in children:
		if child.name.begins_with("CropComponent"):
			var animated_sprite = child.get_node("AnimatedSprite2D")
			if animated_sprite:
				crops_animated_sprites.append(animated_sprite)
	return crops_animated_sprites

func get_tutorial_nodes() -> Dictionary:
	# Get current map based on world?
	var tutorial_nodes = {
		"texture_rect": $UI/TextureRect,
		"text_label": $UI/TextureRect/RichTextLabel,
		"animated_arrow": $World/Map1/AnimatedArrow,
		"markers": []
	}
	var children = $World/Map1.get_children()
	for child in children:
		if child.name.begins_with("TutorialPosition"):
			tutorial_nodes["markers"].append(child)
	return tutorial_nodes

func get_pressed_nodes() -> Array[BaseButton]:
	var nodes: Array[BaseButton] = []
	var children = $World/Map1.get_children()
	for child in children:
		if child.name.begins_with("CropComponent"):
			nodes.append(child.get_node("CropTextureButton"))
	nodes.append_array([
		$UI/HUD/HUDSettingsButton,
		$UI/FarmhousePanel/VBoxContainer/ConvertButton,
		$UI/CropTypeSelectorPanel/CropTypeSelector/TomatoSeed,
		$UI/CropTypeSelectorPanel/CropTypeSelector/CarrotSeed,
		$UI/CropTypeSelectorPanel/CropTypeSelector/PotatoSeed
	])
	return nodes

func get_input_event_nodes() -> Array[Area2D]:
	var nodes: Array[Area2D] = []
	var children = $World/Map1.get_children()
	for child in children:
		if child.name.begins_with("CropComponent") or child.name == "Farmhouse":
			nodes.append(child)
	return nodes

func get_changed_nodes() -> Array[Range]:
	return [
		$UI/SettingsPanel/Settings/HBoxContainer/HSliderBackground,
		$UI/SettingsPanel/Settings/HBoxContainer2/HSliderEffects
	]

func get_selected_nodes() -> Array[OptionButton]:
	return [
		$UI/SettingsPanel/Settings/HBoxContainer3/OptionButton
	]
