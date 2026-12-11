/**
 * HGroup
 *
 * Updated by @DonoG on 26/1/16 to enable X,Y and Z rotations
 */

package hype;
import processing.core.PGraphics;

public class HGroup extends HDrawable {

	public HGroup() {
		transformsChildren(true).stylesChildren(true);
	}

	@Override
	public HGroup createCopy() {
		HGroup copy = new HGroup();
		copy.copyPropertiesFrom(this);
		return copy;
	}

	@Override
	public void paintAll(PGraphics g, boolean usesZ, float alphaPc) {
		if (alphaPc<=0) return;

		// Perform a trimmed down version of super.paintAll()
		g.pushMatrix();

		if (usesZ) {
			g.translate(x, y, z);
			g.rotateX(rotationXRad);
			g.rotateY(rotationYRad);
			g.rotateZ(rotationZRad);
		} else {
			g.translate(x, y);
			g.rotate(rotationZRad);
		}

		alphaPc *= alphaPc;
		HDrawable child = firstChild;
		while (child != null) {
			child.paintAll(g, usesZ, alphaPc);
			child = child.next();
		}
		g.popMatrix();
	}

	@Override
	public void drawPrimitive(PGraphics g, boolean b, float x, float y, float f) {}

	// ---------------------------------------------------------------
	// Generated: the chainable setters, re-declared so they hand back
	// HGroup instead of HDrawable. A chain keeps its own type, so no cast is
	// needed. Each one only calls the original. Do not edit by hand.
	// ---------------------------------------------------------------

	@Override public HGroup loc(float newX, float newY) { super.loc(newX, newY); return this; }
	@Override public HGroup loc(float newX, float newY, float newZ) { super.loc(newX, newY, newZ); return this; }
	@Override public HGroup loc(processing.core.PVector pt) { super.loc(pt); return this; }
	@Override public HGroup x(float newX) { super.x(newX); return this; }
	@Override public HGroup y(float newY) { super.y(newY); return this; }
	@Override public HGroup z(float newZ) { super.z(newZ); return this; }
	@Override public HGroup move(float dx, float dy) { super.move(dx, dy); return this; }
	@Override public HGroup move(float dx, float dy, float dz) { super.move(dx, dy, dz); return this; }
	@Override public HGroup locAt(int where) { super.locAt(where); return this; }
	@Override public HGroup anchor(float pxX, float pxY) { super.anchor(pxX, pxY); return this; }
	@Override public HGroup anchor(processing.core.PVector pt) { super.anchor(pt); return this; }
	@Override public HGroup anchorX(float pxX) { super.anchorX(pxX); return this; }
	@Override public HGroup anchorY(float pxY) { super.anchorY(pxY); return this; }
	@Override public HGroup anchorUV(float u, float v) { super.anchorUV(u, v); return this; }
	@Override public HGroup anchorU(float u) { super.anchorU(u); return this; }
	@Override public HGroup anchorV(float v) { super.anchorV(v); return this; }
	@Override public HGroup anchorAt(int where) { super.anchorAt(where); return this; }
	@Override public HGroup size(float w, float h) { super.size(w, h); return this; }
	@Override public HGroup size(float s) { super.size(s); return this; }
	@Override public HGroup size(processing.core.PVector s) { super.size(s); return this; }
	@Override public HGroup width(float w) { super.width(w); return this; }
	@Override public HGroup height(float h) { super.height(h); return this; }
	@Override public HGroup scale(float s) { super.scale(s); return this; }
	@Override public HGroup scale(float sw, float sh) { super.scale(sw, sh); return this; }
	@Override public HGroup proportional(boolean b) { super.proportional(b); return this; }
	@Override public HGroup transformsChildren(boolean b) { super.transformsChildren(b); return this; }
	@Override public HGroup fill(int clr) { super.fill(clr); return this; }
	@Override public HGroup fill(int clr, int alpha) { super.fill(clr, alpha); return this; }
	@Override public HGroup fill(int r, int g, int b) { super.fill(r, g, b); return this; }
	@Override public HGroup fill(int r, int g, int b, int a) { super.fill(r, g, b, a); return this; }
	@Override public HGroup noFill() { super.noFill(); return this; }
	@Override public HGroup stroke(int clr) { super.stroke(clr); return this; }
	@Override public HGroup stroke(int clr, int alpha) { super.stroke(clr, alpha); return this; }
	@Override public HGroup stroke(int r, int g, int b) { super.stroke(r, g, b); return this; }
	@Override public HGroup stroke(int r, int g, int b, int a) { super.stroke(r, g, b, a); return this; }
	@Override public HGroup noStroke() { super.noStroke(); return this; }
	@Override public HGroup strokeCap(int type) { super.strokeCap(type); return this; }
	@Override public HGroup strokeJoin(int type) { super.strokeJoin(type); return this; }
	@Override public HGroup strokeWeight(float f) { super.strokeWeight(f); return this; }
	@Override public HGroup stylesChildren(boolean b) { super.stylesChildren(b); return this; }
	@Override public HGroup rotation(float deg) { super.rotation(deg); return this; }
	@Override public HGroup rotationRad(float rad) { super.rotationRad(rad); return this; }
	@Override public HGroup rotate(float deg) { super.rotate(deg); return this; }
	@Override public HGroup rotateRad(float rad) { super.rotateRad(rad); return this; }
	@Override public HGroup rotationX(float deg) { super.rotationX(deg); return this; }
	@Override public HGroup rotationXRad(float rad) { super.rotationXRad(rad); return this; }
	@Override public HGroup rotateX(float deg) { super.rotateX(deg); return this; }
	@Override public HGroup rotateXRad(float rad) { super.rotateXRad(rad); return this; }
	@Override public HGroup rotationY(float deg) { super.rotationY(deg); return this; }
	@Override public HGroup rotationYRad(float rad) { super.rotationYRad(rad); return this; }
	@Override public HGroup rotateY(float deg) { super.rotateY(deg); return this; }
	@Override public HGroup rotateYRad(float rad) { super.rotateYRad(rad); return this; }
	@Override public HGroup rotationZ(float deg) { super.rotationZ(deg); return this; }
	@Override public HGroup rotationZRad(float rad) { super.rotationZRad(rad); return this; }
	@Override public HGroup rotateZ(float deg) { super.rotateZ(deg); return this; }
	@Override public HGroup rotateZRad(float rad) { super.rotateZRad(rad); return this; }
	@Override public HGroup rotatesChildren(boolean b) { super.rotatesChildren(b); return this; }
	@Override public HGroup rotationOnAxis(float deg, float x, float y, float z) { super.rotationOnAxis(deg, x, y, z); return this; }
	@Override public HGroup rotationOnAxisRad(float rad, float x, float y, float z) { super.rotationOnAxisRad(rad, x, y, z); return this; }
	@Override public HGroup alpha(int a) { super.alpha(a); return this; }
	@Override public HGroup alphaPc(float f) { super.alphaPc(f); return this; }
	@Override public HGroup visibility(boolean v) { super.visibility(v); return this; }
	@Override public HGroup show() { super.show(); return this; }
	@Override public HGroup hide() { super.hide(); return this; }
	@Override public HGroup alphaShift(int da) { super.alphaShift(da); return this; }
	@Override public HGroup alphaShiftPc(float f) { super.alphaShiftPc(f); return this; }
	@Override public HGroup extras(HBundle b) { super.extras(b); return this; }
	@Override public HGroup obj(String key, Object value) { super.obj(key, value); return this; }
	@Override public HGroup num(String key, float value) { super.num(key, value); return this; }
	@Override public HGroup bool(String key, boolean value) { super.bool(key, value); return this; }
}
