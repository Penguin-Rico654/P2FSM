extends State


# Called every frame. 'delta' is the elapsed time since the previous frame.
func process(delta: float) -> void:
	print("process called")
	if not Input.is_action_pressed("move"):
		transfer_to.emit(siblings["Idle"], self)


func on_entry(from: State):
	print("Now Moving")


func on_exit(to: State):
	print("Now exiting Moving")
