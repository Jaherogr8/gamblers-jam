extends Control


var is_open: bool= false

func _ready():
	open()
	

func open():
	visible = true
	is_open = true


func close():
	visible = false
	is_open = false
	
#open close skript
