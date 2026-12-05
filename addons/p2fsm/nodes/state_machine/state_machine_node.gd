class_name StateMachine
extends State

@export var default_states: Dictionary[StringName, State]

var current_states: Dictionary[StringName, State]
var children: Dictionary[StringName, Node]
var child_state_machines: Dictionary[StringName, StateMachine]
var child_states: Dictionary[StringName, State]


func _ready() -> void:
	update_children()
	current_states.assign(default_states)


func state_machine_process(delta: float):
	for child in current_states.values():
		child.process()
		if child is StateMachine:
			child.state_machine_process(delta)


func state_machine_physics_process(delta: float):
	for child in current_states.values():
		child.physics_process()
		if child is StateMachine:
			child.state_machine_physics_process(delta)


func update_children():
	for child: Node in get_children():
		if not children.has(child.name):
			children[child.name] = child
			if child is StateMachine:
				child_state_machines[child.name] = child
				continue
			if child is State:
				child_states[child.name] = child
				continue

	for child: StateMachine in child_state_machines.values():
		_assign_state_and_derivatives_dict(child)
		child.connect("transfer_to", _on_transfer_to)
	for child: State in child_state_machines.values():
		_assign_state_and_derivatives_dict(child)
		child.connect("transfer_to", _on_transfer_to)
		child.parent = self


func _on_transfer_to(destination: State, from: State):
	from.exit(destination)
	current_states.erase(from.name)
	current_states[destination.name]
	destination.enter(from)


func _assign_state_and_derivatives_dict(child: State):
	child.references.assign(references)
	child.siblings.assign(children)
	child.siblings.erase(child.name)
