class_name SoundModel

var _parent_node: Node
var _background_music_player: AudioStreamPlayer
var _effects_players: Array[AudioStreamPlayer]

var _can_play_background: bool = true
var _background_bus_name: StringName = "Background"
var _effects_bus_name: StringName = "Effects"

func _init(parent_node: Node, audio_stream: AudioStream, background_bus_volume: float = 1., effects_bus_volume: float = 1.):
	set_background_bus_volume(background_bus_volume)
	set_effects_bus_volume(effects_bus_volume)

	_parent_node = parent_node
	_background_music_player = AudioStreamPlayer.new()
	_background_music_player.bus = _background_bus_name
	_background_music_player.stream = audio_stream
	_parent_node.add_child(_background_music_player)

func process():
	if _can_play_background and not _background_music_player.playing:
		_background_music_player.play()

func play_background_music():
	_can_play_background = true

func stop_background_music():
	_can_play_background = false
	if _background_music_player.playing:
		_background_music_player.stop()

func set_background_bus_volume(volume_db: float):
	AudioServer.set_bus_volume_db(
		AudioServer.get_bus_index(_background_bus_name),
		volume_db
		#linear_to_db(volume_db)
	)

#func set_background_music_loop(loop: bool):
	#_background_music_player.loop = loop

func set_effects_bus_volume(volume_db: float):
	AudioServer.set_bus_volume_db(
		AudioServer.get_bus_index(_effects_bus_name),
		volume_db
		#linear_to_db(volume_db)
	)

func play_sound_effect(audio_stream: AudioStream):
	var sound_player = _get_available_sound_player()
	sound_player.bus = _effects_bus_name
	sound_player.stream = audio_stream
	sound_player.play()

func _get_available_sound_player() -> AudioStreamPlayer:
	for player in _effects_players:
		if not player.playing:
			return player

	# If no available player, create a new one
	var new_player = AudioStreamPlayer.new()
	_effects_players.append(new_player)
	_parent_node.add_child(new_player)
	return new_player
