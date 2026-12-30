# Statue doodles

Ten gothic pictures: a statue in the middle, large crayon drawings all around it. Everything is code, written in [Blood](https://blood-lang.org). The statues are sculpted and lit in 3D, and the drawings are made stroke by stroke. No image generators, no photos, no scans.

<p align="center">
<a href="pictures/for-x/1-seraph.jpg"><img src="pictures/small/1-seraph.jpg" width="19%" alt="Seraph: a marble girl with four black wings full of eyes"></a>
<a href="pictures/for-x/2-medusa.jpg"><img src="pictures/small/2-medusa.jpg" width="19%" alt="Medusa: a cracked marble bust with snakes for hair"></a>
<a href="pictures/for-x/3-sleeper.jpg"><img src="pictures/small/3-sleeper.jpg" width="19%" alt="Sleeper: a marble girl lying under a black tree that holds a red labyrinth moon"></a>
<a href="pictures/for-x/4-lovers.jpg"><img src="pictures/small/4-lovers.jpg" width="19%" alt="Lovers: two marble figures under a stained-glass heart pierced by swords"></a>
<a href="pictures/for-x/5-drowned.jpg"><img src="pictures/small/5-drowned.jpg" width="19%" alt="Drowned: a giant marble head on the sea floor under an upside-down cathedral"></a>
<br>
<a href="pictures/for-x/6-gate.jpg"><img src="pictures/small/6-gate.jpg" width="19%" alt="The Gate: a bronze lion knocker on a church door"></a>
<a href="pictures/for-x/7-nine-lives.jpg"><img src="pictures/small/7-nine-lives.jpg" width="19%" alt="Nine Lives: an obsidian cat under two giant hands and nine moons"></a>
<a href="pictures/for-x/8-hounds.jpg"><img src="pictures/small/8-hounds.jpg" width="19%" alt="Hounds: a broken porcelain head with greyhounds leaping out of it"></a>
<a href="pictures/for-x/9-burning-church.jpg"><img src="pictures/small/9-burning-church.jpg" width="19%" alt="The Burning Church: an amber cathedral inside a ring of two salamanders"></a>
<a href="pictures/for-x/10-bitten-moon.jpg"><img src="pictures/small/10-bitten-moon.jpg" width="19%" alt="The Bitten Moon: a giant wolf biting a moon full of amethyst"></a>
</p>

Click a picture to see it at 3600 x 4800.

| | Picture | The statue | The drawings |
|---|---|---|---|
| 1 | Seraph | A girl in stained marble | Four black wings full of open eyes, a dark stained-glass sun |
| 2 | Medusa | A cracked marble bust | Living snakes for hair, one huge patterned serpent |
| 3 | Sleeper | A marble girl on a stone couch | A black tree that grows from her hands and holds a red labyrinth moon |
| 4 | Lovers | Two marble figures | A stained-glass heart pierced by six swords, ravens, black roses |
| 5 | Drowned | A giant broken marble head | An upside-down cathedral, an octopus, a lanternfish |
| 6 | The Gate | A bronze lion knocker, green with age | A church door with gargoyles, and a stair into the night behind the keyhole |
| 7 | Nine Lives | A cat of polished obsidian | Two giant hands, nine moons on strings, a tail that winds around small black churches |
| 8 | Hounds | A porcelain head mended with gold | Greyhounds on gold leashes, running out of the broken crown |
| 9 | The Burning Church | A cathedral of glowing amber | Two horned salamanders chasing each other's tails through fire |
| 10 | The Bitten Moon | A moon split open on amethyst | A giant black wolf with stars in its fur, and tiny people mining the crystals |

## Draw one yourself

Install [Blood](https://blood-lang.org) (made with version 0.0.26), then:

```sh
./draw.sh 6 gate.png 3
```

The first number is the picture. The last is the size: 3 gives 3600 x 4800 and 1 gives 1200 x 1600. The first time, the statue has to be photographed, which takes a few minutes. After that a picture takes a few seconds.

## How it works

- **Statues** (`src/stone/`): each one is modelled as a solid shape, then lit by following rays of light. Rain leaves its dirt on the marble where it would really run. In bronze and porcelain the rays also bounce, and in obsidian, amber and amethyst they bend and take on colour as they pass through.
- **Drawings** (the rest of `src/`): every mark is one stroke of a crayon, pastel, chalk, pen or blade. It only leaves colour where it presses hard enough against the grain of the paper.
- **Pictures** (`src/one.blood` to `src/ten.blood`): start here to change what is in them.

## License

[MIT](LICENSE)
