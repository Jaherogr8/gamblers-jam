class_name StateMachine extends Node
@export var initial_state: State
var active_state: State
var fighter: Fighter
func _ready() -> void:
	if fighter == null and get_parent() is Fighter:
		fighter= get_parent()
	
	fighter = get_parent() as Fighter
	
	for child_state: State in get_children():
		child_state.fighter = fighter
		child_state.switch_state.connect(change_state)
	
	if initial_state:
		active_state = initial_state
	change_state(active_state)
func _process(delta: float) -> void:
	if active_state:
		active_state.update(delta)
func _physics_process(delta: float) -> void:
	if active_state:
		active_state.physics_update(delta)
func change_state(new_state: State)-> void:
	if new_state == active_state:
		return
	if active_state:
		active_state.exit_state()
	active_state = new_state
	if active_state:
		active_state.enter_state()
		#print("state_changed to "+str(active_state))
		fighter.state_changed(active_state)
	
