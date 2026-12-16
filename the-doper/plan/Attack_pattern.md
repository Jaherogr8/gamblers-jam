# The Doper

## Tasks:

- enemy ai

  - make it work

  - make it progressively get harder

- reward system

- balance game

- implement effects

- tutorial

- win?

## Enemy Ai:

Auslöser: 

- Während laufen / blocken umentscheiden

  - lerp reaktionshäufigkeit

- Attacke fertig

  - lerp nächste attacke

- Spieler macht etwas

  - lerp antwort

- besser -> schneller?

  - lerp reaktionsgeschwindigkeit

| Auslöser            | forward | back | idle | light_attack | heavy_attack | block |
| ------------------- | ------- | ---- | ---- | ------------ | ------------ | ----- |
| Weak enemy          | 10      | 10   | 20   | 20           | 20           | 20    |
| Gegner light attack | 0       | 30   | 0    | 15           | 5            | 50    |
| Gegner heavy attack | 0       | 40   | 0    | 40           | 15           | 5     |
| Gegner block        | 10      | 0    | 0    | 10           | 45           | 25    |
| große distanz:      | 60      | 0    | 35   | 0            | 0            | 5     |
| kleine distanz      | 0       | 20   | 0    | 30           | 30           | 20    |
