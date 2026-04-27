extends Control

func resume():
	get_tree().paused = false
	$AnimationPlayer.play_backwards("Blur")
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
func pause():
	get_tree().paused = true
	$AnimationPlayer.play("Blur")
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
func testEsc():
	if Input.is_action_just_pressed("esc") and get_tree().paused == false:
		pause()
	elif Input.is_action_just_pressed("esc") and get_tree().pause == true:
		resume()

func _on_resume_pressed() -> void:
	resume()


func _on_quit_pressed():
	get_tree().quit

func _process(delta):
	testEsc()
