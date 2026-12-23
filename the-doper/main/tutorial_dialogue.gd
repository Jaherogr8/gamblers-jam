extends Control

@onready var label: RichTextLabel = $Label
var text_visible: bool = false
var tween: Tween

var dialogue_list: Array[String] = [
	"[font_size=48]Welcome to [b][u][color=#ff0000]THE DOPER![/color][/u][/b][/font_size]
[font_size=32]Your Goal is to get good at boxing except after 7 years you still suck.
Open the Blackmarket to continue...",
	"[font_size=32]This is why you buy Items from this handsome totally not shady man.
Verry legal btw...
Scroll through the menu and buy yourself a [u]Flask[/u], [u]Weird Chemical[/u] and [u]Plutonium[/u]. 
Then come to the Lab!",
	"[font_size=32]Here you can use the good stuff you just bought and make your own shurely not banned [b][color=#ff0000]D[/color][color=#ff8000]O[/color][color=#ffff00]P[/color][color=#00ff00]E[/color][color=#0000ff]S[/color][/b]
with various [b]Amount[/b] (Multiplier), [b]Strength[/b] (Booster) and [b]Effects[/b] (Ingredients)
Test it out, put the result into the top inventory and return to Home.",
	"[font_size=32]Here you then drag it intot the selection to use it in the next round.
Then click fight to start the fair battle.
In the arena, you use [u]A[/u] and [u]D[/u] to navigatte left and right, [u]J[/u] to block, [u]K[/u] for a light attack and [u]L[/u] for a heavy attack (Or activate mobile support in the top right).
Always remember: block against light, light against heavy and heavy against block.
[b]Now GOOD LUCK!!![/b]",
]

func next(part: int):
	visible = true
	text_visible = false
	tween = create_tween()
	label.text = dialogue_list[part]
	var length: float = label.get_total_character_count()/80.0
	tween.tween_property(label, "visible_ratio", 1, length).from(0.0)
	tween.tween_callback(func(): text_visible = true)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if text_visible:
			visible = false
		elif tween and tween.is_valid():
			tween.custom_step(9999.0)
