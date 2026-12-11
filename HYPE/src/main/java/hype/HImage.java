package hype;

import hype.interfaces.HImageHolder;
import processing.core.PGraphics;
import processing.core.PImage;

public class HImage extends HDrawable implements HImageHolder {
	private PImage image;

	public HImage() {
		this(null);
	}

	public HImage(Object imgArg) {
		image(imgArg);
	}

	@Override
	public HImage createCopy() {
		HImage copy = new HImage(image);
		copy.copyPropertiesFrom(this);
		return copy;
	}

	public HImage resetSize() {
		if(image == null) size(0f,0f);
		else size(image.width, image.height);
		return this;
	}

	public HImage image(Object imgArg) {
		image = H.getImage(imgArg);
		return resetSize();
	}

	public PImage image() {
		return image;
	}

	public HImage tint(int clr) {
		fill(clr);
		return this;
	}

	public HImage tint(int clr, int alpha) {
		fill(clr, alpha);
		return this;
	}

	public HImage tint(int r, int g, int b) {
		fill(r,g,b);
		return this;
	}

	public HImage tint(int r, int g, int b, int a) {
		fill(r,g,b,a);
		return this;
	}

	public int tint() {
		return fill();
	}

	public int getColor(float x, float y) {
		int c = image.get( Math.round(x), Math.round(y) );
		return c;
	}

	@Override
	public boolean containsRel(float relX, float relY) {
		if(image == null ||
				image.width <= 0 || image.height <= 0 ||
				width <= 0 || height <= 0)
			return false;
		int ix = Math.round(relX * image.width/ width);
		int iy = Math.round(relY * image.height/ height);
		return (0 < image.get(ix,iy)>>>24);
	}

	@Override
	public void drawPrimitive(PGraphics g, boolean usesZ, float drawX, float drawY, float alphaPc) {
		if(image ==null) return;

		// This awkward alpha separation is due to pjs compatibility issues
		alphaPc *= (fill >>>24);
		g.tint( fill | 0xFF000000, Math.round(alphaPc) );

		// Determine if the image will be flipped
		int wscale = 1;
		int hscale = 1;
		float w = width;
		float h = height;
		if(width < 0) {
			w = -width;
			wscale = -1;
			drawX = -drawX;
		}
		if(height < 0) {
			h = -height;
			hscale = -1;
			drawY = -drawY;
		}

		// Flip and draw the image
		g.pushMatrix();
			g.scale(wscale, hscale);
			g.image(image, drawX,drawY, w,h);
		g.popMatrix();
	}

	// ---------------------------------------------------------------
	// Generated: the chainable setters, re-declared so they hand back
	// HImage instead of HDrawable. A chain keeps its own type, so no cast is
	// needed. Each one only calls the original. Do not edit by hand.
	// ---------------------------------------------------------------

	@Override public HImage loc(float newX, float newY) { super.loc(newX, newY); return this; }
	@Override public HImage loc(float newX, float newY, float newZ) { super.loc(newX, newY, newZ); return this; }
	@Override public HImage loc(processing.core.PVector pt) { super.loc(pt); return this; }
	@Override public HImage x(float newX) { super.x(newX); return this; }
	@Override public HImage y(float newY) { super.y(newY); return this; }
	@Override public HImage z(float newZ) { super.z(newZ); return this; }
	@Override public HImage move(float dx, float dy) { super.move(dx, dy); return this; }
	@Override public HImage move(float dx, float dy, float dz) { super.move(dx, dy, dz); return this; }
	@Override public HImage locAt(int where) { super.locAt(where); return this; }
	@Override public HImage anchor(float pxX, float pxY) { super.anchor(pxX, pxY); return this; }
	@Override public HImage anchor(processing.core.PVector pt) { super.anchor(pt); return this; }
	@Override public HImage anchorX(float pxX) { super.anchorX(pxX); return this; }
	@Override public HImage anchorY(float pxY) { super.anchorY(pxY); return this; }
	@Override public HImage anchorUV(float u, float v) { super.anchorUV(u, v); return this; }
	@Override public HImage anchorU(float u) { super.anchorU(u); return this; }
	@Override public HImage anchorV(float v) { super.anchorV(v); return this; }
	@Override public HImage anchorAt(int where) { super.anchorAt(where); return this; }
	@Override public HImage size(float w, float h) { super.size(w, h); return this; }
	@Override public HImage size(float s) { super.size(s); return this; }
	@Override public HImage size(processing.core.PVector s) { super.size(s); return this; }
	@Override public HImage width(float w) { super.width(w); return this; }
	@Override public HImage height(float h) { super.height(h); return this; }
	@Override public HImage scale(float s) { super.scale(s); return this; }
	@Override public HImage scale(float sw, float sh) { super.scale(sw, sh); return this; }
	@Override public HImage proportional(boolean b) { super.proportional(b); return this; }
	@Override public HImage transformsChildren(boolean b) { super.transformsChildren(b); return this; }
	@Override public HImage fill(int clr) { super.fill(clr); return this; }
	@Override public HImage fill(int clr, int alpha) { super.fill(clr, alpha); return this; }
	@Override public HImage fill(int r, int g, int b) { super.fill(r, g, b); return this; }
	@Override public HImage fill(int r, int g, int b, int a) { super.fill(r, g, b, a); return this; }
	@Override public HImage noFill() { super.noFill(); return this; }
	@Override public HImage stroke(int clr) { super.stroke(clr); return this; }
	@Override public HImage stroke(int clr, int alpha) { super.stroke(clr, alpha); return this; }
	@Override public HImage stroke(int r, int g, int b) { super.stroke(r, g, b); return this; }
	@Override public HImage stroke(int r, int g, int b, int a) { super.stroke(r, g, b, a); return this; }
	@Override public HImage noStroke() { super.noStroke(); return this; }
	@Override public HImage strokeCap(int type) { super.strokeCap(type); return this; }
	@Override public HImage strokeJoin(int type) { super.strokeJoin(type); return this; }
	@Override public HImage strokeWeight(float f) { super.strokeWeight(f); return this; }
	@Override public HImage stylesChildren(boolean b) { super.stylesChildren(b); return this; }
	@Override public HImage rotation(float deg) { super.rotation(deg); return this; }
	@Override public HImage rotationRad(float rad) { super.rotationRad(rad); return this; }
	@Override public HImage rotate(float deg) { super.rotate(deg); return this; }
	@Override public HImage rotateRad(float rad) { super.rotateRad(rad); return this; }
	@Override public HImage rotationX(float deg) { super.rotationX(deg); return this; }
	@Override public HImage rotationXRad(float rad) { super.rotationXRad(rad); return this; }
	@Override public HImage rotateX(float deg) { super.rotateX(deg); return this; }
	@Override public HImage rotateXRad(float rad) { super.rotateXRad(rad); return this; }
	@Override public HImage rotationY(float deg) { super.rotationY(deg); return this; }
	@Override public HImage rotationYRad(float rad) { super.rotationYRad(rad); return this; }
	@Override public HImage rotateY(float deg) { super.rotateY(deg); return this; }
	@Override public HImage rotateYRad(float rad) { super.rotateYRad(rad); return this; }
	@Override public HImage rotationZ(float deg) { super.rotationZ(deg); return this; }
	@Override public HImage rotationZRad(float rad) { super.rotationZRad(rad); return this; }
	@Override public HImage rotateZ(float deg) { super.rotateZ(deg); return this; }
	@Override public HImage rotateZRad(float rad) { super.rotateZRad(rad); return this; }
	@Override public HImage rotatesChildren(boolean b) { super.rotatesChildren(b); return this; }
	@Override public HImage rotationOnAxis(float deg, float x, float y, float z) { super.rotationOnAxis(deg, x, y, z); return this; }
	@Override public HImage rotationOnAxisRad(float rad, float x, float y, float z) { super.rotationOnAxisRad(rad, x, y, z); return this; }
	@Override public HImage alpha(int a) { super.alpha(a); return this; }
	@Override public HImage alphaPc(float f) { super.alphaPc(f); return this; }
	@Override public HImage visibility(boolean v) { super.visibility(v); return this; }
	@Override public HImage show() { super.show(); return this; }
	@Override public HImage hide() { super.hide(); return this; }
	@Override public HImage alphaShift(int da) { super.alphaShift(da); return this; }
	@Override public HImage alphaShiftPc(float f) { super.alphaShiftPc(f); return this; }
	@Override public HImage extras(HBundle b) { super.extras(b); return this; }
	@Override public HImage obj(String key, Object value) { super.obj(key, value); return this; }
	@Override public HImage num(String key, float value) { super.num(key, value); return this; }
	@Override public HImage bool(String key, boolean value) { super.bool(key, value); return this; }
}
