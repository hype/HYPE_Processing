package hype;

import processing.core.PGraphics;

public class HRect extends HDrawable {
	private float tl, tr, bl, br;

	public HRect() {}

	public HRect(float s) {
		size(s);
	}

	public HRect(float w, float h) {
		size(w,h);
	}

	public HRect(float w, float h, float roundingRadius) {
		size(w,h);
		rounding(roundingRadius);
	}

	@Override
	public HRect createCopy() {
		HRect copy = new HRect();
		copy.tl = tl;
		copy.tr = tr;
		copy.bl = bl;
		copy.br = br;
		copy.copyPropertiesFrom(this);
		return copy;
	}

	public HRect rounding(float radius) {
		tl = tr = bl = br = radius;
		return this;
	}

	public HRect rounding(
		float topleft, float topright,
		float bottomright, float bottomleft
	) {
		tl = topleft;
		tr = topright;
		br = bottomright;
		bl = bottomleft;
		return this;
	}

	public float rounding() {
		return roundingTL();
	}

	public HRect roundingTL(float radius) {
		tl = radius;
		return this;
	}

	public float roundingTL() {
		return tl;
	}

	public HRect roundingTR(float radius) {
		tr = radius;
		return this;
	}

	public float roundingTR() {
		return tr;
	}

	public HRect roundingBR(float radius) {
		br = radius;
		return this;
	}

	public float roundingBR() {
		return br;
	}

	public HRect roundingBL(float radius) {
		bl = radius;
		return this;
	}

	public float roundingBL() {
		return bl;
	}

	@Override
	public void drawPrimitive(PGraphics g, boolean usesZ, float drawX, float drawY, float alphaPc) {
		applyStyle(g,alphaPc);
		g.rect(drawX,drawY, width, height, tl, tr, br, bl);
	}

	// ---------------------------------------------------------------
	// Generated: the chainable setters, re-declared so they hand back
	// HRect instead of HDrawable. A chain keeps its own type, so no cast is
	// needed. Each one only calls the original. Do not edit by hand.
	// ---------------------------------------------------------------

	@Override public HRect loc(float newX, float newY) { super.loc(newX, newY); return this; }
	@Override public HRect loc(float newX, float newY, float newZ) { super.loc(newX, newY, newZ); return this; }
	@Override public HRect loc(processing.core.PVector pt) { super.loc(pt); return this; }
	@Override public HRect x(float newX) { super.x(newX); return this; }
	@Override public HRect y(float newY) { super.y(newY); return this; }
	@Override public HRect z(float newZ) { super.z(newZ); return this; }
	@Override public HRect move(float dx, float dy) { super.move(dx, dy); return this; }
	@Override public HRect move(float dx, float dy, float dz) { super.move(dx, dy, dz); return this; }
	@Override public HRect locAt(int where) { super.locAt(where); return this; }
	@Override public HRect anchor(float pxX, float pxY) { super.anchor(pxX, pxY); return this; }
	@Override public HRect anchor(processing.core.PVector pt) { super.anchor(pt); return this; }
	@Override public HRect anchorX(float pxX) { super.anchorX(pxX); return this; }
	@Override public HRect anchorY(float pxY) { super.anchorY(pxY); return this; }
	@Override public HRect anchorUV(float u, float v) { super.anchorUV(u, v); return this; }
	@Override public HRect anchorU(float u) { super.anchorU(u); return this; }
	@Override public HRect anchorV(float v) { super.anchorV(v); return this; }
	@Override public HRect anchorAt(int where) { super.anchorAt(where); return this; }
	@Override public HRect size(float w, float h) { super.size(w, h); return this; }
	@Override public HRect size(float s) { super.size(s); return this; }
	@Override public HRect size(processing.core.PVector s) { super.size(s); return this; }
	@Override public HRect width(float w) { super.width(w); return this; }
	@Override public HRect height(float h) { super.height(h); return this; }
	@Override public HRect scale(float s) { super.scale(s); return this; }
	@Override public HRect scale(float sw, float sh) { super.scale(sw, sh); return this; }
	@Override public HRect proportional(boolean b) { super.proportional(b); return this; }
	@Override public HRect transformsChildren(boolean b) { super.transformsChildren(b); return this; }
	@Override public HRect fill(int clr) { super.fill(clr); return this; }
	@Override public HRect fill(int clr, int alpha) { super.fill(clr, alpha); return this; }
	@Override public HRect fill(int r, int g, int b) { super.fill(r, g, b); return this; }
	@Override public HRect fill(int r, int g, int b, int a) { super.fill(r, g, b, a); return this; }
	@Override public HRect noFill() { super.noFill(); return this; }
	@Override public HRect stroke(int clr) { super.stroke(clr); return this; }
	@Override public HRect stroke(int clr, int alpha) { super.stroke(clr, alpha); return this; }
	@Override public HRect stroke(int r, int g, int b) { super.stroke(r, g, b); return this; }
	@Override public HRect stroke(int r, int g, int b, int a) { super.stroke(r, g, b, a); return this; }
	@Override public HRect noStroke() { super.noStroke(); return this; }
	@Override public HRect strokeCap(int type) { super.strokeCap(type); return this; }
	@Override public HRect strokeJoin(int type) { super.strokeJoin(type); return this; }
	@Override public HRect strokeWeight(float f) { super.strokeWeight(f); return this; }
	@Override public HRect stylesChildren(boolean b) { super.stylesChildren(b); return this; }
	@Override public HRect rotation(float deg) { super.rotation(deg); return this; }
	@Override public HRect rotationRad(float rad) { super.rotationRad(rad); return this; }
	@Override public HRect rotate(float deg) { super.rotate(deg); return this; }
	@Override public HRect rotateRad(float rad) { super.rotateRad(rad); return this; }
	@Override public HRect rotationX(float deg) { super.rotationX(deg); return this; }
	@Override public HRect rotationXRad(float rad) { super.rotationXRad(rad); return this; }
	@Override public HRect rotateX(float deg) { super.rotateX(deg); return this; }
	@Override public HRect rotateXRad(float rad) { super.rotateXRad(rad); return this; }
	@Override public HRect rotationY(float deg) { super.rotationY(deg); return this; }
	@Override public HRect rotationYRad(float rad) { super.rotationYRad(rad); return this; }
	@Override public HRect rotateY(float deg) { super.rotateY(deg); return this; }
	@Override public HRect rotateYRad(float rad) { super.rotateYRad(rad); return this; }
	@Override public HRect rotationZ(float deg) { super.rotationZ(deg); return this; }
	@Override public HRect rotationZRad(float rad) { super.rotationZRad(rad); return this; }
	@Override public HRect rotateZ(float deg) { super.rotateZ(deg); return this; }
	@Override public HRect rotateZRad(float rad) { super.rotateZRad(rad); return this; }
	@Override public HRect rotatesChildren(boolean b) { super.rotatesChildren(b); return this; }
	@Override public HRect rotationOnAxis(float deg, float x, float y, float z) { super.rotationOnAxis(deg, x, y, z); return this; }
	@Override public HRect rotationOnAxisRad(float rad, float x, float y, float z) { super.rotationOnAxisRad(rad, x, y, z); return this; }
	@Override public HRect alpha(int a) { super.alpha(a); return this; }
	@Override public HRect alphaPc(float f) { super.alphaPc(f); return this; }
	@Override public HRect visibility(boolean v) { super.visibility(v); return this; }
	@Override public HRect show() { super.show(); return this; }
	@Override public HRect hide() { super.hide(); return this; }
	@Override public HRect alphaShift(int da) { super.alphaShift(da); return this; }
	@Override public HRect alphaShiftPc(float f) { super.alphaShiftPc(f); return this; }
	@Override public HRect extras(HBundle b) { super.extras(b); return this; }
	@Override public HRect obj(String key, Object value) { super.obj(key, value); return this; }
	@Override public HRect num(String key, float value) { super.num(key, value); return this; }
	@Override public HRect bool(String key, boolean value) { super.bool(key, value); return this; }
}
