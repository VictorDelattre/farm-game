class_name CustomMainLoop
extends SceneTree

var time_elapsed = 0

func _initialize():
	set_auto_accept_quit(false)
	print("Initialized:")
	print("  Starting time: %s" % str(time_elapsed))

func _process(delta):
	time_elapsed += delta

func _finalize():
	print("Finalized:")
	print("  End time: %s" % str(time_elapsed))
