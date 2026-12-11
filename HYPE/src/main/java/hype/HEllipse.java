package hype;

import processing.core.PConstants;
import processing.core.PGraphics;

public class HEllipse extends HDrawable {
	private int mode;
	private float startRad, endRad;

	public HEllipse() {
		mode = PConstants.PIE;
	}

	public HEllipse(float ellipseRadius) {
		this();
		radius(ellipseRadius);
	}

	public HEllipse(float radiusX, float radiusY) {
		this();
		radius(radiusX,radiusY);
	}

	@Override
	public HEllipse createCopy() {
		HEllipse copy = new HEllipse();
		copy.copyPropertiesFrom(this);
		return copy;
	}

	public HEllipse radius(float r) {
		size(r*2);
		return this;
	}

	public HEllipse radius(float radiusX, float radiusY) {
		size(radiusX*2,radiusY*2);
		return this;
	}

	public HEllipse radiusX(float radiusX) {
		width(radiusX * 2);
		return this;
	}

	public float radiusX() {
		return width /2;
	}

	public HEllipse radiusY(float radiusY) {
		height(radiusY * 2);
		return this;
	}

	public float radiusY() {
		return height /2;
	}

	public boolean isCircle() {
		return width == height;
	}

	public HEllipse mode(int t) {
		mode = t;
		return this;
	}

	public float mode() {
		return mode;
	}

	public HEllipse start(float deg) {
		return startRad(deg * H.D2R);
	}

	public float start() {
		return startRad * H.R2D;
	}

	public HEllipse startRad(float rad) {
		startRad = HMath.normalizeAngleRad(rad);
		if(startRad > endRad) endRad += PConstants.TWO_PI;
		return this;
	}

	public float startRad() {
		return startRad;
	}

	public HEllipse end(float deg) {
		return endRad(deg * H.D2R);
	}

	public float end() {
		return endRad * H.R2D;
	}

	public HEllipse endRad(float rad) {
		endRad = HMath.normalizeAngleRad(rad);
		if(startRad > endRad) endRad += PConstants.TWO_PI;
		return this;
	}

	public float endRad() {
		return endRad;
	}

	@Override
	public boolean containsRel(float relX, float relY) {
		float cx = width /2;
		float cy = height /2;
		float dcx = relX - cx;
		float dcy = relY - cy;

		boolean inEllipse = ((dcx*dcx)/(cx*cx) + (dcy*dcy)/(cy*cy) <= 1);

		// If mode is closed, just check if it's in the ellipse
		if(startRad == endRad) return inEllipse;

		// Return false regardless of mode if it's not inside the ellipse
		else if(!inEllipse) return false;

		if(mode == PConstants.PIE) {
			float ptAngle = (float) Math.atan2(dcy*cx, dcx*cy);
			if(startRad > ptAngle) ptAngle += PConstants.TWO_PI;
			return (startRad <=ptAngle && ptAngle<= endRad);
		} else {
			float end = HMath.squishAngleRad(cx, cy, endRad);
			float start = HMath.squishAngleRad(cx, cy, startRad);
			float[] pt1 = HMath.ellipsePointRadArr(cx,cy, cx,cy, end);
			float[] pt2 = HMath.ellipsePointRadArr(cx,cy, cx,cy, start);
			return HMath.rightOfLine(pt1[0],pt1[1], pt2[0],pt2[1], relX,relY);
		}
	}

	@Override
	public void drawPrimitive(PGraphics g, boolean usesZ, float drawX,float drawY,float alphaPc) {
		applyStyle(g,alphaPc);

		drawX += width /2;
		drawY += height /2;

		if(startRad == endRad) {
			g.ellipse(drawX, drawY, width, height);
		} else {
			g.arc(drawX,drawY, width, height, startRad, endRad, mode);
		}
	}

	// ---------------------------------------------------------------
	// Generated: the chainable setters, re-declared so they hand back
	// HEllipse instead of HDrawable. A chain keeps its own type, so no cast is
	// needed. Each one only calls the original. Do not edit by hand.
	// ---------------------------------------------------------------

	@Override public HEllipse loc(float newX, float newY) { super.loc(newX, newY); return this; }
	@Override public HEllipse loc(float newX, float newY, float newZ) { super.loc(newX, newY, newZ); return this; }
	@Override public HEllipse loc(processing.core.PVector pt) { super.loc(pt); return this; }
	@Override public HEllipse x(float newX) { super.x(newX); return this; }
	@Override public HEllipse y(float newY) { super.y(newY); return this; }
	@Override public HEllipse z(float newZ) { super.z(newZ); return this; }
	@Override public HEllipse move(float dx, float dy) { super.move(dx, dy); return this; }
	@Override public HEllipse move(float dx, float dy, float dz) { super.move(dx, dy, dz); return this; }
	@Override public HEllipse locAt(int where) { super.locAt(where); return this; }
	@Override public HEllipse anchor(float pxX, float pxY) { super.anchor(pxX, pxY); return this; }
	@Override public HEllipse anchor(processing.core.PVector pt) { super.anchor(pt); return this; }
	@Override public HEllipse anchorX(float pxX) { super.anchorX(pxX); return this; }
	@Override public HEllipse anchorY(float pxY) { super.anchorY(pxY); return this; }
	@Override public HEllipse anchorUV(float u, float v) { super.anchorUV(u, v); return this; }
	@Override public HEllipse anchorU(float u) { super.anchorU(u); return this; }
	@Override public HEllipse anchorV(float v) { super.anchorV(v); return this; }
	@Override public HEllipse anchorAt(int where) { super.anchorAt(where); return this; }
	@Override public HEllipse size(float w, float h) { super.size(w, h); return this; }
	@Override public HEllipse size(float s) { super.size(s); return this; }
	@Override public HEllipse size(processing.core.PVector s) { super.size(s); return this; }
	@Override public HEllipse width(float w) { super.width(w); return this; }
	@Override public HEllipse height(float h) { super.height(h); return this; }
	@Override public HEllipse scale(float s) { super.scale(s); return this; }
	@Override public HEllipse scale(float sw, float sh) { super.scale(sw, sh); return this; }
	@Override public HEllipse proportional(boolean b) { super.proportional(b); return this; }
	@Override public HEllipse transformsChildren(boolean b) { super.transformsChildren(b); return this; }
	@Override public HEllipse fill(int clr) { super.fill(clr); return this; }
	@Override public HEllipse fill(int clr, int alpha) { super.fill(clr, alpha); return this; }
	@Override public HEllipse fill(int r, int g, int b) { super.fill(r, g, b); return this; }
	@Override public HEllipse fill(int r, int g, int b, int a) { super.fill(r, g, b, a); return this; }
	@Override public HEllipse noFill() { super.noFill(); return this; }
	@Override public HEllipse stroke(int clr) { super.stroke(clr); return this; }
	@Override public HEllipse stroke(int clr, int alpha) { super.stroke(clr, alpha); return this; }
	@Override public HEllipse stroke(int r, int g, int b) { super.stroke(r, g, b); return this; }
	@Override public HEllipse stroke(int r, int g, int b, int a) { super.stroke(r, g, b, a); return this; }
	@Override public HEllipse noStroke() { super.noStroke(); return this; }
	@Override public HEllipse strokeCap(int type) { super.strokeCap(type); return this; }
	@Override public HEllipse strokeJoin(int type) { super.strokeJoin(type); return this; }
	@Override public HEllipse strokeWeight(float f) { super.strokeWeight(f); return this; }
	@Override public HEllipse stylesChildren(boolean b) { super.stylesChildren(b); return this; }
	@Override public HEllipse rotation(float deg) { super.rotation(deg); return this; }
	@Override public HEllipse rotationRad(float rad) { super.rotationRad(rad); return this; }
	@Override public HEllipse rotate(float deg) { super.rotate(deg); return this; }
	@Override public HEllipse rotateRad(float rad) { super.rotateRad(rad); return this; }
	@Override public HEllipse rotationX(float deg) { super.rotationX(deg); return this; }
	@Override public HEllipse rotationXRad(float rad) { super.rotationXRad(rad); return this; }
	@Override public HEllipse rotateX(float deg) { super.rotateX(deg); return this; }
	@Override public HEllipse rotateXRad(float rad) { super.rotateXRad(rad); return this; }
	@Override public HEllipse rotationY(float deg) { super.rotationY(deg); return this; }
	@Override public HEllipse rotationYRad(float rad) { super.rotationYRad(rad); return this; }
	@Override public HEllipse rotateY(float deg) { super.rotateY(deg); return this; }
	@Override public HEllipse rotateYRad(float rad) { super.rotateYRad(rad); return this; }
	@Override public HEllipse rotationZ(float deg) { super.rotationZ(deg); return this; }
	@Override public HEllipse rotationZRad(float rad) { super.rotationZRad(rad); return this; }
	@Override public HEllipse rotateZ(float deg) { super.rotateZ(deg); return this; }
	@Override public HEllipse rotateZRad(float rad) { super.rotateZRad(rad); return this; }
	@Override public HEllipse rotatesChildren(boolean b) { super.rotatesChildren(b); return this; }
	@Override public HEllipse rotationOnAxis(float deg, float x, float y, float z) { super.rotationOnAxis(deg, x, y, z); return this; }
	@Override public HEllipse rotationOnAxisRad(float rad, float x, float y, float z) { super.rotationOnAxisRad(rad, x, y, z); return this; }
	@Override public HEllipse alpha(int a) { super.alpha(a); return this; }
	@Override public HEllipse alphaPc(float f) { super.alphaPc(f); return this; }
	@Override public HEllipse visibility(boolean v) { super.visibility(v); return this; }
	@Override public HEllipse show() { super.show(); return this; }
	@Override public HEllipse hide() { super.hide(); return this; }
	@Override public HEllipse alphaShift(int da) { super.alphaShift(da); return this; }
	@Override public HEllipse alphaShiftPc(float f) { super.alphaShiftPc(f); return this; }
	@Override public HEllipse extras(HBundle b) { super.extras(b); return this; }
	@Override public HEllipse obj(String key, Object value) { super.obj(key, value); return this; }
	@Override public HEllipse num(String key, float value) { super.num(key, value); return this; }
	@Override public HEllipse bool(String key, boolean value) { super.bool(key, value); return this; }
}
