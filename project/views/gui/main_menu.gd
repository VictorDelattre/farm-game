class_name MainMenuView
extends CanvasLayer

func show_menu():
	Util.set_visibility(self, true)
	Util.set_visibility($VBoxContainer, true)
	Util.set_visibility($Settings, false)
	$VBoxContainer/StartButton.grab_focus()

func hide_menu():
	Util.set_visibility(self, false)

func show_settings():
	Util.set_visibility($VBoxContainer, false)
	Util.set_visibility($Settings, true)

func hide_settings():
	Util.set_visibility($VBoxContainer, true)
	Util.set_visibility($Settings, false)

func get_pressed_nodes() -> Array[BaseButton]:
	return [
		$VBoxContainer/StartButton,
		$VBoxContainer/SettingsButton,
		$VBoxContainer/QuitButton,
		$Settings/BackSettingsButton
	]

func get_changed_nodes() -> Array[Range]:
	return [
		$Settings/HBoxContainer/HSliderBackground,
		$Settings/HBoxContainer2/HSliderEffects
	]

func get_selected_nodes() -> Array[OptionButton]:
	return [
		$Settings/HBoxContainer3/OptionButton
	]
