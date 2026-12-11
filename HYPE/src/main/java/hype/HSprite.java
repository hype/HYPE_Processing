package hype;

import processing.core.PConstants;
import processing.core.PGraphics;
import processing.core.PImage;

public class HSprite extends HDrawable {
	private PImage texture;
	private int tX, tY;

	public HSprite() {}
	
	public HSprite(float s) {
		size(s);
	}
	
	public HSprite(float w, float h) {
		size(w,h);
	}

	public HSprite texture(Object imgArg) {
		texture = H.getImage(imgArg);

		if(texture == null) {
			tX = 0;
			tY = 0;
		} else {
			tX = texture.width;
			tY = texture.height;
		}
		return this;
	}

	@Override
	public HSprite createCopy() {
		HSprite copy = new HSprite();
		copy.texture = texture;
		copy.tX = tX;
		copy.tY = tY;
		copy.extras = extras;
		copy.copyPropertiesFrom(this);
		return copy;
	}

	@Override
	public void drawPrimitive(PGraphics g, boolean usesZ, float drawX, float drawY, float alphaPc) {
		g.textureMode(PConstants.NORMAL);
		g.noStroke();
		g.tint(fill);

		// A sprite with no texture is a plain square: give it its own fill and
		// alpha, like every other drawable. Without this it was drawn in
		// whatever fill Processing happened to be left with, or not at all
		// after a noFill().
		if(texture == null) {
			float faPc = alphaPc * (fill >>> 24);
			g.fill(fill | 0xFF000000, Math.round(faPc));
		}

	    g.pushMatrix();
	    	g.translate(drawX, drawY);
	    	g.scale(width, height);

	    	g.beginShape();
		    	g.texture(texture);
				g.vertex(0, 0, 0, 0);
				g.vertex(1, 0, 1, 0);
				g.vertex(1, 1, 1, 1);
				g.vertex(0, 1, 0, 1);
			g.endShape();

		g.popMatrix();
	}

	// ---------------------------------------------------------------
	// Generated: the chainable setters, re-declared so they hand back
	// HSprite instead of HDrawable. A chain keeps its own type, so no cast is
	// needed. Each one only calls the original. Do not edit by hand.
	// ---------------------------------------------------------------

	@Override public HSprite loc(float newX, float newY) { super.loc(newX, newY); return this; }
	@Override public HSprite loc(float newX, float newY, float newZ) { super.loc(newX, newY, newZ); return this; }
	@Override public HSprite loc(processing.core.PVector pt) { super.loc(pt); return this; }
	@Override public HSprite x(float newX) { super.x(newX); return this; }
	@Override public HSprite y(float newY) { super.y(newY); return this; }
	@Override public HSprite z(float newZ) { super.z(newZ); return this; }
	@Override public HSprite move(float dx, float dy) { super.move(dx, dy); return this; }
	@Override public HSprite move(float dx, float dy, float dz) { super.move(dx, dy, dz); return this; }
	@Override public HSprite locAt(int where) { super.locAt(where); return this; }
	@Override public HSprite anchor(float pxX, float pxY) { super.anchor(pxX, pxY); return this; }
	@Override public HSprite anchor(processing.core.PVector pt) { super.anchor(pt); return this; }
	@Override public HSprite anchorX(float pxX) { super.anchorX(pxX); return this; }
	@Override public HSprite anchorY(float pxY) { super.anchorY(pxY); return this; }
	@Override public HSprite anchorUV(float u, float v) { super.anchorUV(u, v); return this; }
	@Override public HSprite anchorU(float u) { super.anchorU(u); return this; }
	@Override public HSprite anchorV(float v) { super.anchorV(v); return this; }
	@Override public HSprite anchorAt(int where) { super.anchorAt(where); return this; }
	@Override public HSprite size(float w, float h) { super.size(w, h); return this; }
	@Override public HSprite size(float s) { super.size(s); return this; }
	@Override public HSprite size(processing.core.PVector s) { super.size(s); return this; }
	@Override public HSprite width(float w) { super.width(w); return this; }
	@Override public HSprite height(float h) { super.height(h); return this; }
	@Override public HSprite scale(float s) { super.scale(s); return this; }
	@Override public HSprite scale(float sw, float sh) { super.scale(sw, sh); return this; }
	@Override public HSprite proportional(boolean b) { super.proportional(b); return this; }
	@Override public HSprite transformsChildren(boolean b) { super.transformsChildren(b); return this; }
	@Override public HSprite fill(int clr) { super.fill(clr); return this; }
	@Override public HSprite fill(int clr, int alpha) { super.fill(clr, alpha); return this; }
	@Override public HSprite fill(int r, int g, int b) { super.fill(r, g, b); return this; }
	@Override public HSprite fill(int r, int g, int b, int a) { super.fill(r, g, b, a); return this; }
	@Override public HSprite noFill() { super.noFill(); return this; }
	@Override public HSprite stroke(int clr) { super.stroke(clr); return this; }
	@Override public HSprite stroke(int clr, int alpha) { super.stroke(clr, alpha); return this; }
	@Override public HSprite stroke(int r, int g, int b) { super.stroke(r, g, b); return this; }
	@Override public HSprite stroke(int r, int g, int b, int a) { super.stroke(r, g, b, a); return this; }
	@Override public HSprite noStroke() { super.noStroke(); return this; }
	@Override public HSprite strokeCap(int type) { super.strokeCap(type); return this; }
	@Override public HSprite strokeJoin(int type) { super.strokeJoin(type); return this; }
	@Override public HSprite strokeWeight(float f) { super.strokeWeight(f); return this; }
	@Override public HSprite stylesChildren(boolean b) { super.stylesChildren(b); return this; }
	@Override public HSprite rotation(float deg) { super.rotation(deg); return this; }
	@Override public HSprite rotationRad(float rad) { super.rotationRad(rad); return this; }
	@Override public HSprite rotate(float deg) { super.rotate(deg); return this; }
	@Override public HSprite rotateRad(float rad) { super.rotateRad(rad); return this; }
	@Override public HSprite rotationX(float deg) { super.rotationX(deg); return this; }
	@Override public HSprite rotationXRad(float rad) { super.rotationXRad(rad); return this; }
	@Override public HSprite rotateX(float deg) { super.rotateX(deg); return this; }
	@Override public HSprite rotateXRad(float rad) { super.rotateXRad(rad); return this; }
	@Override public HSprite rotationY(float deg) { super.rotationY(deg); return this; }
	@Override public HSprite rotationYRad(float rad) { super.rotationYRad(rad); return this; }
	@Override public HSprite rotateY(float deg) { super.rotateY(deg); return this; }
	@Override public HSprite rotateYRad(float rad) { super.rotateYRad(rad); return this; }
	@Override public HSprite rotationZ(float deg) { super.rotationZ(deg); return this; }
	@Override public HSprite rotationZRad(float rad) { super.rotationZRad(rad); return this; }
	@Override public HSprite rotateZ(float deg) { super.rotateZ(deg); return this; }
	@Override public HSprite rotateZRad(float rad) { super.rotateZRad(rad); return this; }
	@Override public HSprite rotatesChildren(boolean b) { super.rotatesChildren(b); return this; }
	@Override public HSprite rotationOnAxis(float deg, float x, float y, float z) { super.rotationOnAxis(deg, x, y, z); return this; }
	@Override public HSprite rotationOnAxisRad(float rad, float x, float y, float z) { super.rotationOnAxisRad(rad, x, y, z); return this; }
	@Override public HSprite alpha(int a) { super.alpha(a); return this; }
	@Override public HSprite alphaPc(float f) { super.alphaPc(f); return this; }
	@Override public HSprite visibility(boolean v) { super.visibility(v); return this; }
	@Override public HSprite show() { super.show(); return this; }
	@Override public HSprite hide() { super.hide(); return this; }
	@Override public HSprite alphaShift(int da) { super.alphaShift(da); return this; }
	@Override public HSprite alphaShiftPc(float f) { super.alphaShiftPc(f); return this; }
	@Override public HSprite extras(HBundle b) { super.extras(b); return this; }
	@Override public HSprite obj(String key, Object value) { super.obj(key, value); return this; }
	@Override public HSprite num(String key, float value) { super.num(key, value); return this; }
	@Override public HSprite bool(String key, boolean value) { super.bool(key, value); return this; }
}
