# The Doper

## Tasks:

- [x] enemy AI

- [x] make it progressively get harder (execute after attack finished, timing delay)

- [x] reward system

- [x] balance game (money)

- [ ] ?implement effects (learn shaders, kb animation, freeze frames, sfx)

- [ ] tutorial (new art, ckick through)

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

1.:
