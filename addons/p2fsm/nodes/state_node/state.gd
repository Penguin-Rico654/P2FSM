class_name State
extends Node

signal transfer_to(destination: State, from: State)

@export var references: Dictionary[Node, StringName]

var parent_state_machine: StateMachine
var siblings: Dictionary[StringName, Node]


func process(delta: float):
	pass


func physics_process(delta: float):
	pass

func on_entry(from: State):
	pass


func on_exit(to: State):
	pass


# DO NOT CHANGE ORDER
func enter(from: State):
	on_entry(from)


# DO NOT CHANGE ORDER!!!
func exit(to: State):
	on_exit(to)
