const loops = [];
const every = document.getElementById("every");
let everyOn = false;

function label(loop) {
  loop.word.textContent = loop.on ? "Pause loop" : "Play loop";
}

function labelEvery() {
  every.textContent = everyOn ? "Pause all loops" : "Play all loops";
}

function open(loop) {
  if (loop.video) return;
  const video = document.createElement("video");
  const sharp = loop.box.clientWidth * window.devicePixelRatio > 800;
  video.src = sharp ? loop.big : loop.small;
  video.loop = true;
  video.muted = true;
  video.playsInline = true;
  video.tabIndex = -1;
  video.setAttribute("aria-hidden", "true");
  video.style.visibility = "hidden";
  video.addEventListener("playing", () => { video.style.visibility = "visible"; }, { once: true });
  video.addEventListener("error", () => {
    loop.on = false;
    video.remove();
    loop.video = null;
    label(loop);
    loop.word.textContent = "Loop did not load, try again";
  });
  loop.box.append(video);
  loop.video = video;
}

function settle(loop) {
  if (loop.on && loop.seen) {
    open(loop);
    loop.video.play().catch(() => {});
  } else if (loop.video) {
    loop.video.pause();
  }
}

function turn(loop, on) {
  loop.on = on;
  label(loop);
  settle(loop);
}

const watcher = new IntersectionObserver((entries) => {
  for (const entry of entries) {
    const loop = loops.find((l) => l.box === entry.target);
    loop.seen = entry.isIntersecting;
    settle(loop);
  }
}, { rootMargin: "10% 0px" });

for (const link of document.querySelectorAll(".play")) {
  const button = document.createElement("button");
  const word = document.createElement("span");
  const name = document.createElement("span");
  button.type = "button";
  button.className = "play";
  name.className = "unseen";
  name.textContent = ": " + link.dataset.title;
  button.append(word, name);
  const box = link.closest(".sheet").querySelector(".picture");
  const loop = { box, word, big: link.href, small: link.dataset.small, on: false, seen: false, video: null };
  link.replaceWith(button);
  label(loop);
  const flip = () => {
    turn(loop, !loop.on);
    everyOn = loops.every((l) => l.on);
    labelEvery();
  };
  button.addEventListener("click", flip);
  box.addEventListener("click", flip);
  loops.push(loop);
  watcher.observe(box);
}

every.addEventListener("click", () => {
  everyOn = !everyOn;
  labelEvery();
  for (const loop of loops) turn(loop, everyOn);
});
document.getElementById("all").hidden = false;

const film = document.getElementById("film");
const describe = document.getElementById("describe");
if ("speechSynthesis" in window) {
  const track = [...film.textTracks].find((t) => t.kind === "descriptions");
  let speaking = false;
  let full = 1;
  document.getElementById("speech").hidden = false;
  const hush = () => window.speechSynthesis.cancel();
  const say = () => {
    if (!speaking || film.paused || !track.activeCues || !track.activeCues.length) return;
    hush();
    const words = new SpeechSynthesisUtterance(track.activeCues[0].text);
    words.lang = "en";
    words.rate = 1.1;
    window.speechSynthesis.speak(words);
  };
  describe.addEventListener("click", () => {
    speaking = !speaking;
    describe.setAttribute("aria-pressed", String(speaking));
    if (speaking) {
      track.mode = "hidden";
      full = film.volume;
      film.volume = full * 0.3;
      say();
    } else {
      film.volume = full;
      hush();
    }
  });
  track.addEventListener("cuechange", say);
  film.addEventListener("play", say);
  film.addEventListener("pause", hush);
  film.addEventListener("seeking", hush);
}
