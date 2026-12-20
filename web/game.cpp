// The browser drives this sketch at Processing's default 60 frames per second.
#include <emscripten.h>
#include <cmath>
#include <iterator>
#include <string>

using String = std::string;
using boolean = bool;
using std::to_string;
String str(int n) { return to_string(n); }
String nf(int n, int digits) {
    String value = str(n);
    if (value.size() < digits) value.insert(0, digits - value.size(), '0');
    return value;
}

EM_JS(int, imageId, (const char *path), { return Module.host.imageId(UTF8ToString(path)); });
EM_JS(int, imageWidth, (int id), { return Module.host.images[id].naturalWidth; });
EM_JS(int, imageHeight, (int id), { return Module.host.images[id].naturalHeight; });
EM_JS(void, blit, (int id, double x, double y, int w, int h), {
    Module.host.ctx.drawImage(Module.host.images[id], x, y, w, h);
});
EM_JS(int, audioId, (const char *path), { return Module.host.audio.add(UTF8ToString(path)); });
EM_JS(void, playSound, (int id), { Module.host.audio.sounds[id].play(); });
EM_JS(void, pauseSound, (int id), { Module.host.audio.sounds[id].pause(); });
EM_JS(void, rewindSound, (int id), { Module.host.audio.sounds[id].rewind(); });
EM_JS(int, playing, (int id), { return Module.host.audio.sounds[id].playing; });

struct AudioPlayer {
    int id;
    void play() { playSound(id); }
    void pause() { pauseSound(id); }
    void rewind() { rewindSound(id); }
    void trigger() { rewind(); play(); }
    bool isPlaying() { return playing(id); }
};
using AudioSample = AudioPlayer;
AudioPlayer loadAudio(const char *name) { return {audioId(name)}; }

struct PImage {
    int id, width, height;
    void resize(int w, int h) { width = w; height = h; }
};
PImage loadImage(const String &name) {
    int id = imageId(name.c_str());
    return {id, imageWidth(id), imageHeight(id)};
}

namespace sketch {
constexpr int width = 1600, height = 900;
constexpr float HALF_PI = 1.5707963267948966f;
enum { CORNER, CORNERS, CENTER, RADIUS, P2D, RGB, BASELINE, LEFT=37, UP, RIGHT, DOWN };
int key, keyCode, mouseX, mouseY;
bool mousePressed;
int millis() { return int(emscripten_get_now()); }
float dist(float x, float y, float u, float v) { return std::hypot(x-u, y-v); }

// The canvas is already configured for the sketch's size, renderer and font.
void size(int, int, int) {}
void background(int) {}
void smooth() {}
void colorMode(int) {}
using PFont = String;
PFont loadFont(const char *name) { return name; }
void textFont(const PFont &) {}

int origin = CORNER;
void imageMode(int mode) { origin = mode; }
void image(const PImage &img, double x, double y, int w, int h) {
    if (origin == CENTER) { x -= w/2.0; y -= h/2.0; }
    blit(img.id, x, y, w, h);
}
void image(const PImage &img, double x, double y) { image(img, x, y, img.width, img.height); }
void clear() { EM_ASM({ Module.host.ctx.clearRect(0, 0, 1600, 900); }); }
void pushMatrix() { EM_ASM({ Module.host.ctx.save(); }); }
void popMatrix() { EM_ASM({ Module.host.ctx.restore(); }); }
void translate(float x, float y) { EM_ASM({ Module.host.ctx.translate($0, $1); }, x, y); }
void rotate(float angle) { EM_ASM({ Module.host.ctx.rotate($0); }, angle); }
float screenX(float x, float y) {
    return EM_ASM_DOUBLE({ const t = Module.host.ctx.getTransform(); return t.a*$0+t.c*$1+t.e; }, x, y);
}
float screenY(float x, float y) {
    return EM_ASM_DOUBLE({ const t = Module.host.ctx.getTransform(); return t.b*$0+t.d*$1+t.f; }, x, y);
}

int rectOrigin, lineWidth = 1, fillAlpha = 255, lineAlpha = 255;
int gray = 255, red, green, blue;
void rectMode(int mode) { rectOrigin = mode; }
void fill(int shade, int alpha = 255) { gray = shade; fillAlpha = alpha; }
void noFill() { fillAlpha = 0; }
void strokeWeight(int weight) { lineWidth = weight; }
void stroke(int r, int g, int b, int a = 255) { red=r; green=g; blue=b; lineAlpha=a; }
void stroke(int shade, int alpha = 255) { stroke(shade, shade, shade, alpha); }
void noStroke() { lineAlpha = 0; }
void rect(int x, int y, int w, int h) {
    if (rectOrigin == CORNERS) { w -= x; h -= y; }
    EM_ASM({
        const ctx = Module.host.ctx;
        if ($5) {
            ctx.fillStyle = 'rgba('+$4+','+$4+','+$4+','+($5/255)+')';
            ctx.fillRect($0,$1,$2,$3);
        }
        if ($9) {
            ctx.strokeStyle = 'rgba('+$6+','+$7+','+$8+','+($9/255)+')';
            ctx.lineWidth = $10;
            ctx.strokeRect($0,$1,$2,$3);
        }
    }, x,y,w,h,gray,fillAlpha,red,green,blue,lineAlpha,lineWidth);
}

int alignX, alignY, fontSize;
void textAlign(int x, int y = BASELINE) { alignX=x; alignY=y; }
void textSize(int n) { fontSize=n; }
void text(const String &value, int x, int y) {
    double anchor = alignX == LEFT ? 0 : alignX == RIGHT ? 1 : 0.5;
    EM_ASM({
        Module.host.font.draw(Module.host.ctx, UTF8ToString($0), $1, $2, $3, $4, $5, $6/255);
    }, value.c_str(), x, y, fontSize, anchor, alignY==CENTER, fillAlpha);
}

#include "sketch.hpp"

extern "C" {
EMSCRIPTEN_KEEPALIVE void initGame() { setup(); }
EMSCRIPTEN_KEEPALIVE void inputKey(int code, int pressed) {
    key = keyCode = code;
    if (pressed) keyPressed();
    else keyReleased();
}
EMSCRIPTEN_KEEPALIVE void frame(int x, int y, int click) {
    mouseX = x;
    mouseY = y;
    mousePressed = click;
    draw();
}
}
} // namespace sketch
