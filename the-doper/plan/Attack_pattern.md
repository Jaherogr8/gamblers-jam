# The Doper

## Tasks:

- [x] enemy AI

- [x] make it progressively get harder (execute after attack finished, timing delay)

- [x] reward system

- [x] balance game (money)

- [ ] ?implement effects (learn shaders, kb animation, freeze frames, sfx)

- [x] tutorial (new art, ckick through)

- [ ] win?

- [x] mobile support (fight buttons)

## Enemy Ai:

Auslöser: 

-[x] Während laufen / blocken umentscheiden

  -[x] lerp reaktionshäufigkeit

-[x] Attacke fertig

  -[x] lerp nächste attacke

-[x] Spieler macht etwas

  -[x] lerp antwort

-[x] besser -> schneller?

| Auslöser            | forward | back | idle | light_attack | heavy_attack | block |
| ------------------- | ------- | ---- | ---- | ------------ | ------------ | ----- |
| Weak enemy          | 10      | 10   | 20   | 20           | 20           | 20    |
| Gegner light attack | 0       | 30   | 0    | 15           | 5            | 50    |
| Gegner heavy attack | 0       | 40   | 0    | 40           | 15           | 5     |
| Gegner block        | 10      | 0    | 0    | 10           | 45           | 25    |
| große distanz:      | 60      | 0    | 35   | 0            | 0            | 5     |
| kleine distanz      | 0       | 20   | 0    | 30           | 30           | 20    |

## Tutorial:

1:

Welcome to the Doper.

Your Goal is to get good at boxing except after 7 years you still suck.

Open the Blackmarket to continue...

2:

This is why you buy Items from this handsome totally not shady man.

Verry legal btw. 

Scroll through the menu and buy yourself a Flask, Weird Chemical and Plutonium and then come to the Lab!

3:

Here you can use the good stuff you just bought and make your own shurely not banned DOPES with various Amount (Multiplier), Strength (Booster) and Effects (Ingredients) 

Test it out, put the result into the top inventory and return to Home.

4:

Here you then drag it intot your selection to use it in the next round, and click fight to start the fair battle. In the arena, you use A and D to navigatte left and right, J to block, K for a light attack and L for a heavy attack (Or activate mobile support in the top right). Always remember: block against light, light against heavy and heavy against block. Now GOOD LUCK.
