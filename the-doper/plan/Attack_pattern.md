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
| Gegner light attack | 0       | 30   | 0    | 20           | 10           | 40    |
| Gegner heavy attack | 0       | 40   | 0    | 30           | 20           | 10    |
| Gegner block        | 20      | 0    | 0    | 20           | 40           | 20    |
| große distanz:      | 60      | 0    | 40   | 0            | 0            | 20    |
| kleine distanz      | 0       | 20   | 0    | 30           | 30           | 20    |
