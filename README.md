# Statue doodles

Gothic pictures with a statue in the middle and large crayon drawings all around it. There are nine, two of them also in a second set of colours. Each one has a ten-second loop, in which the statue stays still and the drawings come alive around it.

Everything is code, written in [Blood](https://blood-lang.org). The statues are sculpted and lit in 3D, and the drawings are made stroke by stroke. No image generators, no photos, no scans.

**[See the pictures and the film](https://kevintngo.github.io/statue-doodles/)**

<p align="center">
<a href="pictures/for-x/1-seraph.jpg"><img src="pictures/small/1-seraph.jpg" width="19%" alt="Seraph: a marble girl with four black wings full of eyes"></a>
<a href="pictures/for-x/2-medusa.jpg"><img src="pictures/small/2-medusa.jpg" width="19%" alt="Medusa: a cracked marble bust with snakes for hair"></a>
<a href="pictures/for-x/3-sleeper.jpg"><img src="pictures/small/3-sleeper.jpg" width="19%" alt="Sleeper: a marble girl lying under a dark green tree that holds a red labyrinth moon"></a>
<a href="pictures/for-x/4-lovers.jpg"><img src="pictures/small/4-lovers.jpg" width="19%" alt="Lovers: two marble figures under a stained-glass heart pierced by swords"></a>
<a href="pictures/for-x/5-drowned.jpg"><img src="pictures/small/5-drowned.jpg" width="19%" alt="Drowned: a giant marble head on the sea floor under an upside-down cathedral"></a>
<br>
<a href="pictures/for-x/6-gate.jpg"><img src="pictures/small/6-gate.jpg" width="19%" alt="The Gate: a bronze lion knocker on a church door"></a>
<a href="pictures/for-x/7-nine-lives.jpg"><img src="pictures/small/7-nine-lives.jpg" width="19%" alt="Nine Lives: an obsidian cat with closed eyes and moons on red threads"></a>
<a href="pictures/for-x/8-hounds.jpg"><img src="pictures/small/8-hounds.jpg" width="19%" alt="Hounds: a broken porcelain head with greyhounds leaping out of it"></a>
<a href="pictures/for-x/9-bitten-moon.jpg"><img src="pictures/small/9-bitten-moon.jpg" width="19%" alt="The Bitten Moon: a giant wolf biting a moon full of amethyst"></a>
<br>
<a href="pictures/for-x/10-lovers-ash.jpg"><img src="pictures/small/10-lovers-ash.jpg" width="19%" alt="Lovers again, on ash grey paper with white roses"></a>
<a href="pictures/for-x/11-drowned-teal.jpg"><img src="pictures/small/11-drowned-teal.jpg" width="19%" alt="Drowned again, on deep teal paper"></a>
</p>

Click a picture to see it at 3600 x 4800, or a title below to watch its loop.

| | Picture | The statue | The drawings | In the loop |
|---|---|---|---|---|
| 1 | [Seraph](loops/small/1-seraph.mp4) | A girl in stained marble | Four black wings full of open eyes, a dark stained-glass sun | The wings stir, the eyes blink and look around, the glass turns |
| 2 | [Medusa](loops/small/2-medusa.mp4) | A cracked marble bust | Living snakes for hair, one huge patterned serpent | The snakes sway, and colours flow along the serpent |
| 3 | [Sleeper](loops/small/3-sleeper.mp4) | A marble girl on a stone couch, green with algae | A dark tree that grows from her hands and holds a red labyrinth moon | Lights find their way through the labyrinth |
| 4 | [Lovers](loops/small/4-lovers.mp4) | Two marble figures | A stained-glass heart pierced by six swords, ravens, roses | The heart beats and the ravens fly |
| 5 | [Drowned](loops/small/5-drowned.mp4) | A giant broken marble head | An upside-down cathedral, an octopus, a lanternfish | The octopus curls its arms while a shoal swims past |
| 6 | [The Gate](loops/small/6-gate.mp4) | A bronze lion knocker, green with age | A church door with gargoyles, and a stair into the night behind the keyhole | Someone turns the key, and light bursts out |
| 7 | [Nine Lives](loops/small/7-nine-lives.mp4) | A cat of polished obsidian, eyes closed | Moons held on red threads by tiny people, a long striped tail | The moons bob, the tail curls, swallows circle |
| 8 | [Hounds](loops/small/8-hounds.mp4) | A porcelain head mended with gold | Greyhounds on gold leashes, running out of the broken crown | The hounds gallop and the sky wheels |
| 9 | [The Bitten Moon](loops/small/9-bitten-moon.mp4) | An agate moon full of amethyst | A giant black wolf with stars in its fur, and tiny people mining the crystals | A miner throws the crystals into the sky, where they become a star |
| 10 | [Lovers, ash](loops/small/10-lovers-ash.mp4) | As 4 | As 4, on ash grey paper with white roses | As 4 |
| 11 | [Drowned, teal](loops/small/11-drowned-teal.mp4) | As 5 | As 5, on deep teal paper | As 5 |

## Draw one yourself

Install [Blood](https://blood-lang.org) (made with version 0.0.26), then:

```sh
./draw.sh 6 gate.png 3
```

The first number is the picture. The last is the size: 3 gives 3600 x 4800 and 1 gives 1200 x 1600. The first time, the statue has to be photographed, which takes a few minutes. After that a picture takes a few seconds.

For the loop you also need [ffmpeg](https://ffmpeg.org):

```sh
./loop.sh 6 gate.mp4
```

It is 1080 x 1440, exactly ten seconds long, and ends where it began.

## The showcase

```sh
./showcase.sh showcase.mp4
```

This makes one film of all eleven moving pictures, three to five seconds each, with its own soundtrack: a slow waltz for piano and cellos. The music is written note by note in `src/music/tune.blood`. The film takes its cuts from the same notes, so every picture changes on a downbeat. A smaller copy is in [`site/film.mp4`](site/film.mp4).

The instruments are real recordings, free of any copyright (CC0 1.0): the Steinway B grand piano from the [Versilian Community Sample Library](https://github.com/sgossner/VCSL), and the cellos from [VSCO 2 Community Edition](https://github.com/sgossner/VSCO-2-CE). They are too big for this repository. To play the piece yourself, put them in `.tools/notes` as raw 16-bit stereo at 48 kHz, with the names `src/music/players.blood` asks for.

## How it works

- **Statues** (`src/stone/`): each one is modelled as a solid shape, then lit by following rays of light. Rain leaves its dirt on the marble where it would really run. In bronze and porcelain the rays also bounce, and in obsidian and amethyst they bend and take on colour as they pass through.
- **Drawings** (the rest of `src/`): every mark is one stroke of a crayon, pastel, chalk, pen or blade. It only leaves colour where it presses hard enough against the grain of the paper.
- **Motion** (`src/motion.blood`): a loop is 150 drawings, 15 a second. Every one uses the same strokes, only bent, turned or carried along, so nothing flickers. Each movement is back where it started after ten seconds.
- **Music** (`src/music/`): Blood plays every note from a recording, evens out the piano from key to key, and works out how the sound rings in a stone hall.
- **Pictures** (`src/one.blood` to `src/nine.blood`): start here to change what is in them. The second sets of colours are in `src/dye.blood`.

## The page

`index.html` and `site/` are the gallery on GitHub Pages: plain HTML, CSS and one small script, with nothing to build. It is made to meet WCAG 2.2 AA. No loop starts by itself, everything works from the keyboard, every picture is described in words, and the film has captions and optional spoken descriptions.

## License

[MIT](LICENSE)
