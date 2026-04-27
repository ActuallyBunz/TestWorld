extends Node

@onready var pause_menu = $CanvasLayer/PauseMenu

var paused = false

func _ready():
	pause_menu.visible = false
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	print("PAUSE SCRIPT IS RUNNING")
func _process(delta):
	if Input.is_action_just_pressed("ui_cancel"):
		toggle_pause()

func toggle_pause():
	paused = !paused
	get_tree().paused = paused
	pause_menu.visible = paused

	Input.set_mouse_mode(
		Input.MOUSE_MODE_VISIBLE if paused else Input.MOUSE_MODE_CAPTURED
	)

func _on_resume_pressed():
	toggle_pause()

func _on_quit_pressed():
	get_tree().quit()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
