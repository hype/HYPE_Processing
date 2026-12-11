package hype;

import hype.interfaces.HConstants;
import processing.core.PApplet;
import processing.core.PFont;
import processing.core.PGraphics;

public class HText extends HDrawable {
	private PFont font;
	private String text;
	private float descent;

	public HText() {
		this(null,16);
	}

	public HText(String textString) {
		this(textString,16,null);
	}

	public HText(String textString, float size) {
		this(textString,size,null);
	}

	public HText(String textString, float size, Object fontArg) {
		text = textString;

		height = size;
		font(fontArg);

		height(size);
		fill = HConstants.BLACK;
		stroke = HConstants.CLEAR;
	}

	@Override
	public HText createCopy() {
		HText copy = new HText(text, height, font);
		copy.copyPropertiesFrom(this);
		copy.adjustMetrics();
		return copy;
	}

	public HText text(String txt) {
		text = txt;
		adjustMetrics();
		return this;
	}

	public String text() {
		return text;
	}

	public HText font(Object arg) {
		PApplet app = H.app();

		if(arg instanceof PFont) {
			font = (PFont) arg;
		} else if(arg instanceof String) {
			String str = (String) arg;
			font = (str.indexOf(".vlw",str.length()-4) > 0)?
				app.loadFont(str) : app.createFont(str,64);
		} else if(arg instanceof HText) {
			font = ((HText) arg).font;
		} else if(arg == null) {
			font = app.createFont("SansSerif",64);
		}
		adjustMetrics();
		return this;
	}

	public PFont font() {
		return font;
	}

	public HText fontSize(float f) {
		return height(f);
	}

	public float fontSize() {
		return height;
	}

	private void adjustMetrics() {
		PApplet app = H.app();
		app.pushStyle();
		app.textFont(font,(height < 0)? -height : height);

		descent = app.textDescent();
		width = (text ==null)? 0 :
			(width <0)? -app.textWidth(text) : app.textWidth(text);

		app.popStyle();
	}

	@Override
	public HText width(float w) {
		if(w<0 == width >0) width = -width;
		return this;
	}

	@Override
	public HText height(float h) {
		height = h;
		adjustMetrics();
		return this;
	}

	@Override
	public boolean containsRel(float relX, float relY) {
		if(text == null || height == 0) return false;
		int numChars = text.length();
		float ratio = 64 / height;
		float xoff = 0;
		float yoff = (height - descent) * ratio;
		relX *= ratio;
		relY *= ratio;

		for(int i=0; i<numChars; ++i) {
			char c = text.charAt(i);
			PFont.Glyph g = font.getGlyph(c);

			int pxx = Math.round(relX - xoff);
			int pxy = Math.round(relY - yoff) + g.topExtent;

			if(g.image.get(pxx, pxy)>>>24 > 0) return true;

			xoff += g.setWidth;
		}
		return false;
	}

	@Override
	public void drawPrimitive(PGraphics g, boolean usesZ, float drawX, float drawY, float alphaPc) {
		if(text == null) return;

		applyStyle(g,alphaPc);

		// Determine whether this text will be flipped
		int wscale = 1;
		int hscale = 1;
		float h = height;
		if(width < 0) {
			wscale = -1;
			drawX = -drawX;
		}
		if(height < 0) {
			h = -height;
			hscale = -1;
			drawY = -drawY;
		}

		g.pushMatrix();
			g.scale(wscale, hscale);
			g.textFont(font,h);
			g.text(text,drawX,drawY+h- descent);
		g.popMatrix();
	}

	// ---------------------------------------------------------------
	// Generated: the chainable setters, re-declared so they hand back
	// HText instead of HDrawable. A chain keeps its own type, so no cast is
	// needed. Each one only calls the original. Do not edit by hand.
	// ---------------------------------------------------------------

	@Override public HText loc(float newX, float newY) { super.loc(newX, newY); return this; }
	@Override public HText loc(float newX, float newY, float newZ) { super.loc(newX, newY, newZ); return this; }
	@Override public HText loc(processing.core.PVector pt) { super.loc(pt); return this; }
	@Override public HText x(float newX) { super.x(newX); return this; }
	@Override public HText y(float newY) { super.y(newY); return this; }
	@Override public HText z(float newZ) { super.z(newZ); return this; }
	@Override public HText move(float dx, float dy) { super.move(dx, dy); return this; }
	@Override public HText move(float dx, float dy, float dz) { super.move(dx, dy, dz); return this; }
	@Override public HText locAt(int where) { super.locAt(where); return this; }
	@Override public HText anchor(float pxX, float pxY) { super.anchor(pxX, pxY); return this; }
	@Override public HText anchor(processing.core.PVector pt) { super.anchor(pt); return this; }
	@Override public HText anchorX(float pxX) { super.anchorX(pxX); return this; }
	@Override public HText anchorY(float pxY) { super.anchorY(pxY); return this; }
	@Override public HText anchorUV(float u, float v) { super.anchorUV(u, v); return this; }
	@Override public HText anchorU(float u) { super.anchorU(u); return this; }
	@Override public HText anchorV(float v) { super.anchorV(v); return this; }
	@Override public HText anchorAt(int where) { super.anchorAt(where); return this; }
	@Override public HText size(float w, float h) { super.size(w, h); return this; }
	@Override public HText size(float s) { super.size(s); return this; }
	@Override public HText size(processing.core.PVector s) { super.size(s); return this; }
	@Override public HText scale(float s) { super.scale(s); return this; }
	@Override public HText scale(float sw, float sh) { super.scale(sw, sh); return this; }
	@Override public HText proportional(boolean b) { super.proportional(b); return this; }
	@Override public HText transformsChildren(boolean b) { super.transformsChildren(b); return this; }
	@Override public HText fill(int clr) { super.fill(clr); return this; }
	@Override public HText fill(int clr, int alpha) { super.fill(clr, alpha); return this; }
	@Override public HText fill(int r, int g, int b) { super.fill(r, g, b); return this; }
	@Override public HText fill(int r, int g, int b, int a) { super.fill(r, g, b, a); return this; }
	@Override public HText noFill() { super.noFill(); return this; }
	@Override public HText stroke(int clr) { super.stroke(clr); return this; }
	@Override public HText stroke(int clr, int alpha) { super.stroke(clr, alpha); return this; }
	@Override public HText stroke(int r, int g, int b) { super.stroke(r, g, b); return this; }
	@Override public HText stroke(int r, int g, int b, int a) { super.stroke(r, g, b, a); return this; }
	@Override public HText noStroke() { super.noStroke(); return this; }
	@Override public HText strokeCap(int type) { super.strokeCap(type); return this; }
	@Override public HText strokeJoin(int type) { super.strokeJoin(type); return this; }
	@Override public HText strokeWeight(float f) { super.strokeWeight(f); return this; }
	@Override public HText stylesChildren(boolean b) { super.stylesChildren(b); return this; }
	@Override public HText rotation(float deg) { super.rotation(deg); return this; }
	@Override public HText rotationRad(float rad) { super.rotationRad(rad); return this; }
	@Override public HText rotate(float deg) { super.rotate(deg); return this; }
	@Override public HText rotateRad(float rad) { super.rotateRad(rad); return this; }
	@Override public HText rotationX(float deg) { super.rotationX(deg); return this; }
	@Override public HText rotationXRad(float rad) { super.rotationXRad(rad); return this; }
	@Override public HText rotateX(float deg) { super.rotateX(deg); return this; }
	@Override public HText rotateXRad(float rad) { super.rotateXRad(rad); return this; }
	@Override public HText rotationY(float deg) { super.rotationY(deg); return this; }
	@Override public HText rotationYRad(float rad) { super.rotationYRad(rad); return this; }
	@Override public HText rotateY(float deg) { super.rotateY(deg); return this; }
	@Override public HText rotateYRad(float rad) { super.rotateYRad(rad); return this; }
	@Override public HText rotationZ(float deg) { super.rotationZ(deg); return this; }
	@Override public HText rotationZRad(float rad) { super.rotationZRad(rad); return this; }
	@Override public HText rotateZ(float deg) { super.rotateZ(deg); return this; }
	@Override public HText rotateZRad(float rad) { super.rotateZRad(rad); return this; }
	@Override public HText rotatesChildren(boolean b) { super.rotatesChildren(b); return this; }
	@Override public HText rotationOnAxis(float deg, float x, float y, float z) { super.rotationOnAxis(deg, x, y, z); return this; }
	@Override public HText rotationOnAxisRad(float rad, float x, float y, float z) { super.rotationOnAxisRad(rad, x, y, z); return this; }
	@Override public HText alpha(int a) { super.alpha(a); return this; }
	@Override public HText alphaPc(float f) { super.alphaPc(f); return this; }
	@Override public HText visibility(boolean v) { super.visibility(v); return this; }
	@Override public HText show() { super.show(); return this; }
	@Override public HText hide() { super.hide(); return this; }
	@Override public HText alphaShift(int da) { super.alphaShift(da); return this; }
	@Override public HText alphaShiftPc(float f) { super.alphaShiftPc(f); return this; }
	@Override public HText extras(HBundle b) { super.extras(b); return this; }
	@Override public HText obj(String key, Object value) { super.obj(key, value); return this; }
	@Override public HText num(String key, float value) { super.num(key, value); return this; }
	@Override public HText bool(String key, boolean value) { super.bool(key, value); return this; }
}
