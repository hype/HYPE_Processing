package hype;

import processing.core.PGraphics;
import processing.core.PApplet;

public class HSphere extends HDrawable3D {
	private boolean useDetail = false;
	private int currentDetail = 20;
	public HSphere() {}

	public HSphere(float radius) {
		radius(radius);
	}

	public HSphere(float radiusw, float radiush, float radiusd) {
		radius(radiusw, radiush, radiusd);
	}

	public HSphere radius(float f) {
		return (HSphere) size(f*2);
	}

	public HSphere radius(float radiusw, float radiush, float radiusd) {
		return (HSphere) size(radiusw*2, radiush*2, radiusd*2);
	}

	public HSphere sphereDetail(int i) {
		useDetail = true;
		currentDetail = i;
		return this;
	}

	public int sphereDetail() {
		return currentDetail;
	}

	@Override
	protected void onResize(float oldW, float oldH, float newW, float newH) {
		height = depth = width;
		super.onResize(oldW, oldH, newW, newH);
	}

	@Override
	public HSphere createCopy() {
		HSphere copy = new HSphere();
		copy.copyPropertiesFrom(this);
		copy.depth = depth;
		copy.anchorW = anchorW;
		return copy;
	}

	@Override
	public void drawPrimitive(PGraphics g, boolean usesZ, float drawX, float drawY, float alphaPc) {
		applyStyle(g, alphaPc);
		if(useDetail) g.sphereDetail(currentDetail);
		g.pushMatrix();
			g.translate(drawX+ width /2, drawY+ height /2, -anchorZ()+ depth /2);
			//g.scale(width, height, depth);
			//g.sphere(1);

			/*
				Hot fix for weird stroke on sphere when scaling
				TODO: need to look at this again to make it better
			*/
			g.sphere(width);

		g.popMatrix();
	}

	// ---------------------------------------------------------------
	// Generated: the chainable setters, re-declared so they hand back
	// HSphere instead of HDrawable3D. A chain keeps its own type, so no cast is
	// needed. Each one only calls the original. Do not edit by hand.
	// ---------------------------------------------------------------

	@Override public HSphere loc(float newX, float newY) { super.loc(newX, newY); return this; }
	@Override public HSphere loc(float newX, float newY, float newZ) { super.loc(newX, newY, newZ); return this; }
	@Override public HSphere loc(processing.core.PVector pt) { super.loc(pt); return this; }
	@Override public HSphere x(float newX) { super.x(newX); return this; }
	@Override public HSphere y(float newY) { super.y(newY); return this; }
	@Override public HSphere z(float newZ) { super.z(newZ); return this; }
	@Override public HSphere move(float dx, float dy) { super.move(dx, dy); return this; }
	@Override public HSphere move(float dx, float dy, float dz) { super.move(dx, dy, dz); return this; }
	@Override public HSphere locAt(int where) { super.locAt(where); return this; }
	@Override public HSphere anchor(float pxX, float pxY) { super.anchor(pxX, pxY); return this; }
	@Override public HSphere anchor(processing.core.PVector pt) { super.anchor(pt); return this; }
	@Override public HSphere anchorX(float pxX) { super.anchorX(pxX); return this; }
	@Override public HSphere anchorY(float pxY) { super.anchorY(pxY); return this; }
	@Override public HSphere anchorUV(float u, float v) { super.anchorUV(u, v); return this; }
	@Override public HSphere anchorU(float u) { super.anchorU(u); return this; }
	@Override public HSphere anchorV(float v) { super.anchorV(v); return this; }
	@Override public HSphere size(float w, float h) { super.size(w, h); return this; }
	@Override public HSphere width(float w) { super.width(w); return this; }
	@Override public HSphere height(float h) { super.height(h); return this; }
	@Override public HSphere scale(float sw, float sh) { super.scale(sw, sh); return this; }
	@Override public HSphere proportional(boolean b) { super.proportional(b); return this; }
	@Override public HSphere transformsChildren(boolean b) { super.transformsChildren(b); return this; }
	@Override public HSphere fill(int clr) { super.fill(clr); return this; }
	@Override public HSphere fill(int clr, int alpha) { super.fill(clr, alpha); return this; }
	@Override public HSphere fill(int r, int g, int b) { super.fill(r, g, b); return this; }
	@Override public HSphere fill(int r, int g, int b, int a) { super.fill(r, g, b, a); return this; }
	@Override public HSphere noFill() { super.noFill(); return this; }
	@Override public HSphere stroke(int clr) { super.stroke(clr); return this; }
	@Override public HSphere stroke(int clr, int alpha) { super.stroke(clr, alpha); return this; }
	@Override public HSphere stroke(int r, int g, int b) { super.stroke(r, g, b); return this; }
	@Override public HSphere stroke(int r, int g, int b, int a) { super.stroke(r, g, b, a); return this; }
	@Override public HSphere noStroke() { super.noStroke(); return this; }
	@Override public HSphere strokeCap(int type) { super.strokeCap(type); return this; }
	@Override public HSphere strokeJoin(int type) { super.strokeJoin(type); return this; }
	@Override public HSphere strokeWeight(float f) { super.strokeWeight(f); return this; }
	@Override public HSphere stylesChildren(boolean b) { super.stylesChildren(b); return this; }
	@Override public HSphere rotation(float deg) { super.rotation(deg); return this; }
	@Override public HSphere rotationRad(float rad) { super.rotationRad(rad); return this; }
	@Override public HSphere rotate(float deg) { super.rotate(deg); return this; }
	@Override public HSphere rotateRad(float rad) { super.rotateRad(rad); return this; }
	@Override public HSphere rotationX(float deg) { super.rotationX(deg); return this; }
	@Override public HSphere rotationXRad(float rad) { super.rotationXRad(rad); return this; }
	@Override public HSphere rotateX(float deg) { super.rotateX(deg); return this; }
	@Override public HSphere rotateXRad(float rad) { super.rotateXRad(rad); return this; }
	@Override public HSphere rotationY(float deg) { super.rotationY(deg); return this; }
	@Override public HSphere rotationYRad(float rad) { super.rotationYRad(rad); return this; }
	@Override public HSphere rotateY(float deg) { super.rotateY(deg); return this; }
	@Override public HSphere rotateYRad(float rad) { super.rotateYRad(rad); return this; }
	@Override public HSphere rotationZ(float deg) { super.rotationZ(deg); return this; }
	@Override public HSphere rotationZRad(float rad) { super.rotationZRad(rad); return this; }
	@Override public HSphere rotateZ(float deg) { super.rotateZ(deg); return this; }
	@Override public HSphere rotateZRad(float rad) { super.rotateZRad(rad); return this; }
	@Override public HSphere rotatesChildren(boolean b) { super.rotatesChildren(b); return this; }
	@Override public HSphere rotationOnAxis(float deg, float x, float y, float z) { super.rotationOnAxis(deg, x, y, z); return this; }
	@Override public HSphere rotationOnAxisRad(float rad, float x, float y, float z) { super.rotationOnAxisRad(rad, x, y, z); return this; }
	@Override public HSphere alpha(int a) { super.alpha(a); return this; }
	@Override public HSphere alphaPc(float f) { super.alphaPc(f); return this; }
	@Override public HSphere visibility(boolean v) { super.visibility(v); return this; }
	@Override public HSphere show() { super.show(); return this; }
	@Override public HSphere hide() { super.hide(); return this; }
	@Override public HSphere alphaShift(int da) { super.alphaShift(da); return this; }
	@Override public HSphere alphaShiftPc(float f) { super.alphaShiftPc(f); return this; }
	@Override public HSphere extras(HBundle b) { super.extras(b); return this; }
	@Override public HSphere obj(String key, Object value) { super.obj(key, value); return this; }
	@Override public HSphere num(String key, float value) { super.num(key, value); return this; }
	@Override public HSphere bool(String key, boolean value) { super.bool(key, value); return this; }
	@Override public HSphere size(float s) { super.size(s); return this; }
	@Override public HSphere size(processing.core.PVector s) { super.size(s); return this; }
	@Override public HSphere size(float w, float h, float d) { super.size(w, h, d); return this; }
	@Override public HSphere depth(float f) { super.depth(f); return this; }
	@Override public HSphere scale(float s) { super.scale(s); return this; }
	@Override public HSphere scale(float sw, float sh, float sd) { super.scale(sw, sh, sd); return this; }
	@Override public HSphere anchor(float ancx, float ancy, float ancz) { super.anchor(ancx, ancy, ancz); return this; }
	@Override public HSphere anchorAt(int where) { super.anchorAt(where); return this; }
	@Override public HSphere anchorZ(float f) { super.anchorZ(f); return this; }
	@Override public HSphere anchorW(float f) { super.anchorW(f); return this; }
}
