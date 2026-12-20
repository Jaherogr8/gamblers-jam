extends Control

@onready var label: RichTextLabel = $Label

var dialogue_progress: int = 0
var dialogue_list: Array[String] = [
	"Welcome to the Doper.\nYour Goal is to get good at boxing except after 7 years you still suck.\nOpen the Blackmarket to continue...",
	"This is why you buy Items from this handsome totally not shady man.\nVerry legal btw...\nScroll through the menu and buy yourself a Flask, Weird Chemical and Plutonium and then come to the Lab!",
	"Here you can use the good stuff you just bought and make your own shurely not banned DOPES\nwith various Amount (Multiplier), Strength (Booster) and Effects (Ingredients)\nTest it out, put the result into the top inventory and return to Home.",
	"Here you then drag it intot your selection to use it in the next round, and click fight to start the fair battle.\nIn the arena, you use A and D to navigatte left and right, J to block, K for a light attack and L for a heavy attack (Or activate mobile support in the top right).\nAlways remember: block against light, light against heavy and heavy against block.\nNow GOOD LUCK.",
]

func next(part: String):
	if part == "res://locations/home/home_screen.tscn" and dialogue_progress == 0:
		#visible = true
		pass
