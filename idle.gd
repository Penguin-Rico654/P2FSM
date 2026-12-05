extends State


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func process(delta: float) -> void:
	if Input.is_action_pressed("move"):
		if self.name in parent_state_machine.current_states:
			transfer_to.emit(siblings["Moving"], self)


func on_entry(from: State):
	print("Now Idle")


func on_exit(to: State):
	print("Now exiting Idle")
