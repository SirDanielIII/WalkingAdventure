// Minim players stay at the end of a clip until rewind(). The sketch calls
// play() every frame for some effects, and explicitly rewinds looping music.
class Sound {
  constructor(bank, name) {
    this.bank = bank;
    this.name = name;
    this.playing = false;
    this.position = 0;
  }

  async load() {
    try {
      const response = await fetch("data/" + this.name);
      if (!response.ok) throw new Error(response.statusText);
      this.buffer = await this.bank.ctx.decodeAudioData(await response.arrayBuffer());
      if (this.playing) this.start();
    } catch (error) {
      console.warn("Cannot load " + this.name, error);
    }
  }

  play() {
    if (this.playing || this.position >= this.buffer?.duration) return;
    this.playing = true;
    if (this.buffer) this.start();
    else if (this.bank.ctx) this.loading ??= this.load();
  }

  start() {
    const ctx = this.bank.ctx;
    const source = ctx.createBufferSource();
    source.buffer = this.buffer;
    source.connect(ctx.destination);
    source.onended = () => {
      if (this.source !== source) return;
      this.source = null;
      this.playing = false;
      this.position = this.buffer.duration;
    };
    this.source = source;
    this.started = ctx.currentTime - this.position;
    source.start(0, this.position);
  }

  pause() {
    this.playing = false;
    if (!this.source) return;
    this.position = this.bank.ctx.currentTime - this.started;
    this.source.stop();
    this.source = null;
  }

  rewind() {
    if (!this.position && !this.source) return;
    const resume = this.playing;
    this.pause();
    this.position = 0;
    if (resume) this.play();
  }
}

export class AudioBank {
  sounds = [];

  add(name) {
    return this.sounds.push(new Sound(this, name)) - 1;
  }

  unlock() {
    if (!window.AudioContext) return;
    if (!this.ctx) {
      this.ctx = new AudioContext();
      for (const sound of this.sounds) {
        // Defer unused soundtracks until they're selected.
        if (sound.playing || !/^(8 Bit Universe|Trap Adventure)/.test(sound.name)) {
          sound.loading = sound.load();
        }
      }
    }
    if (this.ctx.state === "suspended") this.ctx.resume();
  }
}
