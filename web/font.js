// Processing VLW v11 stores big-endian metrics followed by one alpha mask per glyph.
export async function loadFont(path) {
  const response = await fetch(path);
  if (!response.ok) throw new Error("Missing font: " + path);
  const data = new DataView(await response.arrayBuffer());
  const count = data.getInt32(0);
  const size = data.getInt32(8);
  const ascent = data.getInt32(16);
  const descent = data.getInt32(20);
  const glyphs = new Map();
  let offset = 24 + count * 28;
  for (let i = 0; i < count; i++) {
    const metric = n => data.getInt32(24 + i * 28 + n * 4);
    const bitmap = document.createElement("canvas");
    bitmap.width = metric(2);
    bitmap.height = metric(1);
    const ctx = bitmap.getContext("2d");
    const pixels = ctx.createImageData(bitmap.width, bitmap.height);
    pixels.data.fill(255);
    for (let j = 3; j < pixels.data.length; j += 4) {
      pixels.data[j] = data.getUint8(offset++);
    }
    ctx.putImageData(pixels, 0, 0);
    glyphs.set(String.fromCodePoint(metric(0)), {
      bitmap, advance: metric(3), top: metric(4), left: metric(5),
    });
  }
  const space = { advance: glyphs.get("i").advance };
  return {
    draw(ctx, text, x, y, fontSize, anchor, centered, alpha) {
      const line = Array.from(text, ch => glyphs.get(ch) ?? space);
      ctx.save();
      ctx.translate(x, y);
      ctx.scale(fontSize / size, fontSize / size);
      ctx.globalAlpha = alpha;
      let left = -anchor * line.reduce((sum, g) => sum + g.advance, 0);
      const baseline = centered ? (ascent - descent) / 2 : 0;
      for (const g of line) {
        if (g.bitmap) ctx.drawImage(g.bitmap, left + g.left, baseline - g.top);
        left += g.advance;
      }
      ctx.restore();
    },
  };
}
