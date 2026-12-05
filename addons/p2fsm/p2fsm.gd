@tool
extends EditorPlugin


func _enter_tree() -> void:
	# Initialization of the plugin goes here.
	add_custom_type(
		"State",
		"Node",
		preload("res://addons/p2fsm/nodes/state_node/state.gd"),
		preload("res://addons/p2fsm/nodes/state_node/icon.png"),
	)
	add_custom_type(
		"StateMachine",
		"State",
		preload("res://addons/p2fsm/nodes/state_machine/state_machine_node.gd"),
		preload("res://addons/p2fsm/nodes/state_machine/icon.png"),
	)


func _exit_tree() -> void:
	remove_custom_type("StateMachine")
	remove_custom_type("State")


func _enable_plugin() -> void:
	# Add autoloads here.
	pass


func _disable_plugin() -> void:
	# Remove autoloads here.
	pass
