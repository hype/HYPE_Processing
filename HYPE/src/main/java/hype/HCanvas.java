package hype;

import processing.core.PConstants;
import processing.core.PGraphics;
import processing.opengl.PGL;
import processing.opengl.PGraphicsOpenGL;
import processing.opengl.PShader;
import java.util.ArrayList;

public class HCanvas extends HDrawable {
	private PGraphics graphics;
	private String renderer;
	private float filterParam;
	private int filterKind, blendMode, fadeAmt;
	private boolean autoClear, hasFade, hasFilter, hasFilterParam, hasBlend, hasShader, useLights, hasLights, hasBackground;
	private boolean clearDepth;

	private ArrayList<PShader> shader;
	private ArrayList<HLight> lights;

	public HCanvas() {
		this(H.app().width, H.app().height);
	}

	public HCanvas(String bufferRenderer) {
		this(H.app().width, H.app().height, bufferRenderer);
	}

	public HCanvas(float w, float h) {
		this(w, h, PConstants.JAVA2D);
	}

	public HCanvas(float w, float h, String bufferRenderer) {
		renderer = bufferRenderer;
		size(w,h);

		useLights = false;
		hasLights = false;
		hasBackground = false;
	}

	@Override
	public HCanvas createCopy() {
		HCanvas copy = new HCanvas(width, height, renderer);

		copy.autoClear(autoClear).hasFade(hasFade).clearDepth(clearDepth);
		if(hasFilter) copy.filter(filterKind, filterParam);
		if(hasBlend) copy.blend(blendMode);

		copy.copyPropertiesFrom(this);
		return copy;
	}

	protected void updateBuffer() {
		int w = Math.round(width);
		int h = Math.round(height);

		graphics = H.app().createGraphics(w, h, renderer);
		graphics.beginDraw();

		if (hasBackground) {
			graphics.background(fill);
		} else {
			graphics.background(H.CLEAR);
		}

		graphics.endDraw();

		width = w;
		height = h;
	}

	public HCanvas renderer(String s) {
		renderer = s;
		updateBuffer();
		return this;
	}

	public String renderer() {
		return renderer;
	}

	public boolean usesZ() {
		return renderer.equals(PConstants.P3D) || renderer.equals(PConstants.OPENGL);
	}

	public PGraphics graphics() {
		return graphics;
	}

	public HCanvas shader(PShader s) {
		if (!hasShader) {
			hasShader = true;
			shader = new ArrayList<PShader>();
		}
		shader.add(s);
		return this;
	}

	public HCanvas filter(int kind) {
		hasFilter = true;
		hasFilterParam = false;
		filterKind = kind;
		return this;
	}

	public HCanvas filter(int kind, float param) {
		hasFilter = true;
		hasFilterParam = true;
		filterKind = kind;
		filterParam = param;
		return this;
	}

	public HCanvas noFilter() {
		hasFilter = false;
		return this;
	}

	public boolean hasFilter() {
		return hasFilter;
	}

	public HCanvas filterKind(int i) {
		filterKind = i;
		return this;
	}

	public int filterKind() {
		return filterKind;
	}

	public HCanvas filterParam(float f) {
		filterParam = f;
		return this;
	}

	public float filterParam() {
		return filterParam;
	}

	public HCanvas blend() {
		return blend(PConstants.BLEND);
	}

	public HCanvas blend(int mode) {
		hasBlend = true;
		blendMode = mode;
		return this;
	}

	public HCanvas noBlend() {
		hasBlend = false;
		return this;
	}

	public HCanvas hasBlend(boolean b) {
		return (b)? blend() : noBlend();
	}

	public boolean hasBlend() {
		return hasBlend;
	}

	public HCanvas blendMode(int i) {
		blendMode = i;
		return this;
	}

	public int blendMode() {
		return blendMode;
	}

	public HCanvas fade(int fadeAmt) {
		hasFade = true;
		this.fadeAmt = fadeAmt;
		return this;
	}

	public HCanvas noFade() {
		hasFade = false;
		return this;
	}

	public HCanvas hasFade(boolean b) {
		hasFade = b;
		return this;
	}

	public boolean hasFade() {
		return hasFade;
	}

	public HCanvas autoClear(boolean b) {
		autoClear = b;
		return this;
	}

	public boolean autoClear() {
		return autoClear;
	}

	/**
	 * For a 3D canvas that keeps its picture between frames
	 * (`autoClear(false)`): forget, every frame, how near each painted pixel
	 * was.
	 *
	 * A 3D canvas remembers a depth for every pixel it paints, and `fade()`
	 * only fades the color. Left alone, a trail that has almost faded away
	 * still counts as "in front", and hides anything painted later that is
	 * further back. With `clearDepth(true)` each frame is painted on top of
	 * the trail; objects painted in the same frame still hide each other
	 * correctly. Off by default, which is how a canvas has always worked.
	 */
	public HCanvas clearDepth(boolean b) {
		clearDepth = b;
		return this;
	}

	public boolean clearDepth() {
		return clearDepth;
	}

	public HCanvas background(int clr) {
		hasBackground = true;
		fill(clr);
		updateBuffer();
		return this;
	}

	public HCanvas background(int clr, int alpha) {
		hasBackground = true;
		fill(clr, alpha);
		updateBuffer();
		return this;
	}

	public HCanvas background(int r, int g, int b) {
		hasBackground = true;
		fill(r, g, b);
		updateBuffer();
		return this;
	}

	public HCanvas background(int r, int g, int b, int a) {
		hasBackground = true;
		fill(r, g, b, a);
		updateBuffer();
		return this;
	}

	public int background() {
		return fill;
	}

	public HCanvas noBackground() {
		hasBackground = false;
		return (HCanvas) noFill();
	}

	public HCanvas lights() {
		useLights = true;
		return this;
	}
	public HCanvas noLights() {
		useLights = false;
		return this;
	}

	public HCanvas pointLight(float v1, float v2, float v3, float x, float y, float z) {
		addLight(v1, v2, v3, x, y, z, 1);
		return this;
	}

	public HCanvas directionalLight(float v1, float v2, float v3, float x, float y, float z) {
		addLight(v1, v2, v3, x, y, z, 2);
		return this;
	}

	private void addLight(float v1, float v2, float v3, float x, float y, float z, int type) {
		if (!hasLights) {
			useLights = true;
			hasLights = true;
			lights = new ArrayList<HLight>();
		}

		HLight l = new HLight(v1, v2, v3, x, y, z);
		l.type(type);
		lights.add(l);
	}

	@Override
	public HCanvas size(float w, float h) {
		super.width(w);
		super.height(h);
		updateBuffer();
		return this;
	}

	@Override
	public HCanvas width(float w) {
		super.width(w);
		updateBuffer();
		return this;
	}

	@Override
	public HCanvas height(float h) {
		super.height(h);
		updateBuffer();
		return this;
	}

	public void run() {
		// Initialize the buffer
		graphics.beginDraw();

		// Prepare the buffer for this frame
		if(autoClear) {
			if (hasBackground) {
				graphics.background(fill);
			} else {
				graphics.clear();
			}
		} else {
			if(hasFilter) {
				if(hasFilterParam) graphics.filter(filterKind, filterParam);
				else graphics.filter(filterKind);
			}

			if(hasFade) {
				if(!renderer.equals(PConstants.JAVA2D))
					graphics.loadPixels();

				// A pixel that has faded right out goes back to the canvas's
				// background color, still fully see-through. The soft edge of the
				// next thing painted there then blends with that color, and not
				// with whatever was there before. Give the canvas the color of
				// what is behind it with `background(clr, 0)`; a canvas with no
				// background is see-through white, which shows as pale fringes
				// on a dark stage.
				int cleared = fill & 0xFFFFFF;

				int[] pix = graphics.pixels;
				for(int i=0; i<pix.length; ++i) {
					int clr = pix[i];
					int a = clr >>> 24;
					if(a == 0) continue;
					a -= fadeAmt;
					if(a <= 0) {
						pix[i] = hasBackground ? cleared : (clr & 0xFFFFFF);
					} else {
						pix[i] = clr & 0xFFFFFF | (a << 24);
					}
				}
				graphics.updatePixels();
			}
			
			if(hasBlend) {
				graphics.blend(
					0,0, graphics.width, graphics.height,
					0,0, graphics.width, graphics.height, blendMode);
			}

			if(clearDepth && graphics instanceof PGraphicsOpenGL) {
				PGL pgl = graphics.beginPGL();
				pgl.clear(PGL.DEPTH_BUFFER_BIT);
				graphics.endPGL();
			}
		}

		//handle lights
		if (useLights == false) {
			graphics.noLights();
		} else {
			//check if there are any HLights
			if (hasLights) {
				for(HLight l : lights) {
					switch (l.type()) {
						case 1:
							graphics.pointLight(l.v1, l.v2, l.v3, l.x, l.y, l.z);
							break;
						case 2:
							graphics.directionalLight(l.v1, l.v2, l.v3, l.x, l.y, l.z);
							break;
					}
				}
			} else {
				graphics.lights();
			}
		}

		// Draw children
		HDrawable child = firstChild;
		while(child != null) {
			child.paintAll(graphics, usesZ(), this.alphaPc);
			child = child.next();
		}

		if (hasShader) {
			for(PShader s : shader) {
				graphics.filter(s);
			}
		}

		// Finalize the buffer
		graphics.endDraw();
	}

	public void draw(PGraphics g) {
		paintAll(g, g.is3D(), this.alphaPc);
	}

	@Override
	public void paintAll(PGraphics g, boolean zFlag, float alphaPct) {
		if(this.alphaPc <=0 || width ==0 || height ==0) return;

		g.pushMatrix();
			// Rotate and translate
			if(zFlag) g.translate(x, y, z);
			else g.translate(x, y);
			g.rotate(rotationZRad);

			//temporarily changing alpha now that we've messed around with paint methods
			// to make sure everything works the same as it used to
			float tmpAlpha = 0.0f + this.alphaPc;

			// Compute current alpha
			alphaPct *= this.alphaPc;
			this.alphaPc = alphaPct;

			run();

			//put the alpha back to what is was originally
			this.alphaPc = tmpAlpha;

			// Draw the buffer
			g.image(graphics,0,0);
		g.popMatrix();
	}

	@Override
	public void drawPrimitive(PGraphics g, boolean b, float x, float y, float f) {}

	public static class HLight {
		public float v1, v2, v3, x, y, z;
		private int type;

		public HLight(float v1, float v2, float v3, float x, float y, float z) {
				this.v1 = v1;
				this.v2 = v2;
				this.v3 = v3;
				this.x = x;
				this.y = y;
				this.z = z;
		}

		/*
			1 = point
			2 = directional
		*/
		public void type(int type) {
			this.type = type;
		}

		public int type() {
			return this.type;
		}
	}

	// ---------------------------------------------------------------
	// Generated: the chainable setters, re-declared so they hand back
	// HCanvas instead of HDrawable. A chain keeps its own type, so no cast is
	// needed. Each one only calls the original. Do not edit by hand.
	// ---------------------------------------------------------------

	@Override public HCanvas loc(float newX, float newY) { super.loc(newX, newY); return this; }
	@Override public HCanvas loc(float newX, float newY, float newZ) { super.loc(newX, newY, newZ); return this; }
	@Override public HCanvas loc(processing.core.PVector pt) { super.loc(pt); return this; }
	@Override public HCanvas x(float newX) { super.x(newX); return this; }
	@Override public HCanvas y(float newY) { super.y(newY); return this; }
	@Override public HCanvas z(float newZ) { super.z(newZ); return this; }
	@Override public HCanvas move(float dx, float dy) { super.move(dx, dy); return this; }
	@Override public HCanvas move(float dx, float dy, float dz) { super.move(dx, dy, dz); return this; }
	@Override public HCanvas locAt(int where) { super.locAt(where); return this; }
	@Override public HCanvas anchor(float pxX, float pxY) { super.anchor(pxX, pxY); return this; }
	@Override public HCanvas anchor(processing.core.PVector pt) { super.anchor(pt); return this; }
	@Override public HCanvas anchorX(float pxX) { super.anchorX(pxX); return this; }
	@Override public HCanvas anchorY(float pxY) { super.anchorY(pxY); return this; }
	@Override public HCanvas anchorUV(float u, float v) { super.anchorUV(u, v); return this; }
	@Override public HCanvas anchorU(float u) { super.anchorU(u); return this; }
	@Override public HCanvas anchorV(float v) { super.anchorV(v); return this; }
	@Override public HCanvas anchorAt(int where) { super.anchorAt(where); return this; }
	@Override public HCanvas size(float s) { super.size(s); return this; }
	@Override public HCanvas size(processing.core.PVector s) { super.size(s); return this; }
	@Override public HCanvas scale(float s) { super.scale(s); return this; }
	@Override public HCanvas scale(float sw, float sh) { super.scale(sw, sh); return this; }
	@Override public HCanvas proportional(boolean b) { super.proportional(b); return this; }
	@Override public HCanvas transformsChildren(boolean b) { super.transformsChildren(b); return this; }
	@Override public HCanvas fill(int clr) { super.fill(clr); return this; }
	@Override public HCanvas fill(int clr, int alpha) { super.fill(clr, alpha); return this; }
	@Override public HCanvas fill(int r, int g, int b) { super.fill(r, g, b); return this; }
	@Override public HCanvas fill(int r, int g, int b, int a) { super.fill(r, g, b, a); return this; }
	@Override public HCanvas noFill() { super.noFill(); return this; }
	@Override public HCanvas stroke(int clr) { super.stroke(clr); return this; }
	@Override public HCanvas stroke(int clr, int alpha) { super.stroke(clr, alpha); return this; }
	@Override public HCanvas stroke(int r, int g, int b) { super.stroke(r, g, b); return this; }
	@Override public HCanvas stroke(int r, int g, int b, int a) { super.stroke(r, g, b, a); return this; }
	@Override public HCanvas noStroke() { super.noStroke(); return this; }
	@Override public HCanvas strokeCap(int type) { super.strokeCap(type); return this; }
	@Override public HCanvas strokeJoin(int type) { super.strokeJoin(type); return this; }
	@Override public HCanvas strokeWeight(float f) { super.strokeWeight(f); return this; }
	@Override public HCanvas stylesChildren(boolean b) { super.stylesChildren(b); return this; }
	@Override public HCanvas rotation(float deg) { super.rotation(deg); return this; }
	@Override public HCanvas rotationRad(float rad) { super.rotationRad(rad); return this; }
	@Override public HCanvas rotate(float deg) { super.rotate(deg); return this; }
	@Override public HCanvas rotateRad(float rad) { super.rotateRad(rad); return this; }
	@Override public HCanvas rotationX(float deg) { super.rotationX(deg); return this; }
	@Override public HCanvas rotationXRad(float rad) { super.rotationXRad(rad); return this; }
	@Override public HCanvas rotateX(float deg) { super.rotateX(deg); return this; }
	@Override public HCanvas rotateXRad(float rad) { super.rotateXRad(rad); return this; }
	@Override public HCanvas rotationY(float deg) { super.rotationY(deg); return this; }
	@Override public HCanvas rotationYRad(float rad) { super.rotationYRad(rad); return this; }
	@Override public HCanvas rotateY(float deg) { super.rotateY(deg); return this; }
	@Override public HCanvas rotateYRad(float rad) { super.rotateYRad(rad); return this; }
	@Override public HCanvas rotationZ(float deg) { super.rotationZ(deg); return this; }
	@Override public HCanvas rotationZRad(float rad) { super.rotationZRad(rad); return this; }
	@Override public HCanvas rotateZ(float deg) { super.rotateZ(deg); return this; }
	@Override public HCanvas rotateZRad(float rad) { super.rotateZRad(rad); return this; }
	@Override public HCanvas rotatesChildren(boolean b) { super.rotatesChildren(b); return this; }
	@Override public HCanvas rotationOnAxis(float deg, float x, float y, float z) { super.rotationOnAxis(deg, x, y, z); return this; }
	@Override public HCanvas rotationOnAxisRad(float rad, float x, float y, float z) { super.rotationOnAxisRad(rad, x, y, z); return this; }
	@Override public HCanvas alpha(int a) { super.alpha(a); return this; }
	@Override public HCanvas alphaPc(float f) { super.alphaPc(f); return this; }
	@Override public HCanvas visibility(boolean v) { super.visibility(v); return this; }
	@Override public HCanvas show() { super.show(); return this; }
	@Override public HCanvas hide() { super.hide(); return this; }
	@Override public HCanvas alphaShift(int da) { super.alphaShift(da); return this; }
	@Override public HCanvas alphaShiftPc(float f) { super.alphaShiftPc(f); return this; }
	@Override public HCanvas extras(HBundle b) { super.extras(b); return this; }
	@Override public HCanvas obj(String key, Object value) { super.obj(key, value); return this; }
	@Override public HCanvas num(String key, float value) { super.num(key, value); return this; }
	@Override public HCanvas bool(String key, boolean value) { super.bool(key, value); return this; }
}
