package hype;

import hype.extended.colorist.HColorPool;
import hype.interfaces.HColorist;
import processing.core.PGraphics;
import processing.core.PShape;

public class HShape extends HDrawable {
	private PShape shape;
	private int[] randomFills, randomStrokes;
	private boolean styleDisabled;

	public HShape() {
		shape(null);
	}

	public HShape(Object shapeArg) {
		shape(shapeArg);
	}

	@Override
	public HShape createCopy() {
		HShape copy = new HShape(shape);
		copy.styleDisabled = styleDisabled;
		copy.copyPropertiesFrom(this);
		return copy;
	}

	public HShape resetSize() {
		if (shape == null) {
			size(0, 0);
		} else {
			size(shape.width, shape.height);
		}
		return this;
	}

	public HShape shape(Object shapeArg) {
		if (shapeArg instanceof PShape) {
			shape = (PShape) shapeArg;
		} else if (shapeArg instanceof String) {
			shape = H.app().loadShape((String) shapeArg);
		} else if (shapeArg instanceof HShape) {
			shape = ((HShape) shapeArg).shape;
		} else if (shapeArg == null) {
			shape = null;
		}

		return resetSize();
	}

	public PShape shape() {
		return shape;
	}

	public HShape enableStyle(boolean b) {
		if (b) shape.enableStyle();
		else shape.disableStyle();
		styleDisabled = !b;
		return this;
	}

	public int numChildren() {
		return shape.getChildCount();
	}

	public HShape setChild(int index) {
		int childCount = numChildren();
		if (childCount > 0 && index < childCount) { //check there are children, and index is within bounds
			PShape thisShape = shape.getChild(index);
			// The child's own style only shows while the shape's style is on.
			// Turn it on first, and only when it is off: in P2D and P3D turning
			// the style on puts back the colors the shape had when it was
			// turned off, so doing it after the setters would undo them.
			if (styleDisabled) {
				shape.enableStyle();
				styleDisabled = false;
			}
			thisShape.setFill(fill);
			thisShape.setStroke(true);
			thisShape.setStroke(stroke);
			thisShape.setStrokeWeight(strokeWeight);
			iterateChildren(thisShape);
		}
		return this;
	}

	private HShape iterateChildren(PShape parent) {
		for (int i = 0; i < parent.getChildCount(); ++i) {
			PShape childShape = parent.getChild(i);
			childShape.setFill(fill);
			childShape.setStroke(true);
			childShape.setStroke(stroke);
			childShape.setStrokeWeight(strokeWeight);
			iterateChildren(childShape);
		}
		return this;
	}


	public HShape randomColors(HColorPool colors) {
		return randomColors((HColorist) colors);
	}

	/**
	 * Gives every child of this shape its own color from the colorist,
	 * picked once and remembered. A color pool gives random colors; other
	 * colorists are asked for the color at this shape's location.
	 */
	public HShape randomColors(HColorist colors) {
		int numChildren = shape.getChildCount();
		boolean isFill = colors.appliesFill();
		boolean isStroke = colors.appliesStroke();
		if (isFill) {
			if (randomFills == null || randomFills.length < numChildren)
				randomFills = new int[numChildren];
		} else {
			randomFills = null;
		}
		if (isStroke) {
			if (randomStrokes == null || randomStrokes.length < numChildren)
				randomStrokes = new int[numChildren];
		} else {
			randomStrokes = null;
		}
		for (int i = 0; i < numChildren; ++i) {
			if (isFill) randomFills[i] = colors.getColor(x, y, fill);
			if (isStroke) randomStrokes[i] = colors.getColor(x, y, stroke);
		}
		shape.disableStyle();
		styleDisabled = true;
		return this;
	}

	public HShape resetRandomColors() {
		shape.enableStyle();
		styleDisabled = false;
		randomFills = null;
		randomStrokes = null;
		return this;
	}

	@Override
	public void drawPrimitive(PGraphics g, boolean usesZ, float drawX, float drawY, float alphaPc) {
		if (shape == null) return;

		// Determine if this shape would be flipped
		int wscale = 1;
		int hscale = 1;
		float w = width;
		float h = height;
		if (width < 0) {
			w = -width;
			wscale = -1;
			drawX = -drawX;
		}
		if (height < 0) {
			h = -height;
			hscale = -1;
			drawY = -drawY;
		}

		applyStyle(g, alphaPc);

		g.pushMatrix();
		g.scale(wscale, hscale);

		float alphaFill = (fill >>> 24); //extract transparency/alpha from fill
		float alphaStroke = (stroke >>> 24); //extract transparency/alpha from stroke

		if (alphaPc != 1.0f) { //alpha overrides alpha applied to fill / stroke
			alphaFill = alphaPc * 255;
			alphaStroke = alphaPc * 255;
		}

		// Place and scale once by the size of the shape's own frame (the SVG's
		// width and height), then draw it at its natural size. Asking the
		// renderer to resize it (shape(s, x, y, w, h)) breaks in P2D and P3D:
		// there a shape reports the size of its outline and not of its frame,
		// so art that does not fill its frame, and every child, comes out the
		// wrong size.
		g.translate(drawX, drawY);
		g.scale(w / shape.width, h / shape.height);

		if (randomFills == null && randomStrokes == null) {
			g.shape(shape);
		} else {
			for (int i = 0; i < shape.getChildCount(); ++i) {
				PShape childShape = shape.getChild(i);
				// HACK Workaround for children having 0 size
				childShape.width = shape.width;
				childShape.height = shape.height;

				if (randomFills != null) {
					g.fill(randomFills[i], (int) alphaFill); //added alpha
				}

				if (randomStrokes != null)
					g.stroke(randomStrokes[i], (int) alphaStroke); //added alpha
				g.shape(childShape);
			}
		}
		g.popMatrix();
	}

	// ---------------------------------------------------------------
	// Generated: the chainable setters, re-declared so they hand back
	// HShape instead of HDrawable. A chain keeps its own type, so no cast is
	// needed. Each one only calls the original. Do not edit by hand.
	// ---------------------------------------------------------------

	@Override public HShape loc(float newX, float newY) { super.loc(newX, newY); return this; }
	@Override public HShape loc(float newX, float newY, float newZ) { super.loc(newX, newY, newZ); return this; }
	@Override public HShape loc(processing.core.PVector pt) { super.loc(pt); return this; }
	@Override public HShape x(float newX) { super.x(newX); return this; }
	@Override public HShape y(float newY) { super.y(newY); return this; }
	@Override public HShape z(float newZ) { super.z(newZ); return this; }
	@Override public HShape move(float dx, float dy) { super.move(dx, dy); return this; }
	@Override public HShape move(float dx, float dy, float dz) { super.move(dx, dy, dz); return this; }
	@Override public HShape locAt(int where) { super.locAt(where); return this; }
	@Override public HShape anchor(float pxX, float pxY) { super.anchor(pxX, pxY); return this; }
	@Override public HShape anchor(processing.core.PVector pt) { super.anchor(pt); return this; }
	@Override public HShape anchorX(float pxX) { super.anchorX(pxX); return this; }
	@Override public HShape anchorY(float pxY) { super.anchorY(pxY); return this; }
	@Override public HShape anchorUV(float u, float v) { super.anchorUV(u, v); return this; }
	@Override public HShape anchorU(float u) { super.anchorU(u); return this; }
	@Override public HShape anchorV(float v) { super.anchorV(v); return this; }
	@Override public HShape anchorAt(int where) { super.anchorAt(where); return this; }
	@Override public HShape size(float w, float h) { super.size(w, h); return this; }
	@Override public HShape size(float s) { super.size(s); return this; }
	@Override public HShape size(processing.core.PVector s) { super.size(s); return this; }
	@Override public HShape width(float w) { super.width(w); return this; }
	@Override public HShape height(float h) { super.height(h); return this; }
	@Override public HShape scale(float s) { super.scale(s); return this; }
	@Override public HShape scale(float sw, float sh) { super.scale(sw, sh); return this; }
	@Override public HShape proportional(boolean b) { super.proportional(b); return this; }
	@Override public HShape transformsChildren(boolean b) { super.transformsChildren(b); return this; }
	@Override public HShape fill(int clr) { super.fill(clr); return this; }
	@Override public HShape fill(int clr, int alpha) { super.fill(clr, alpha); return this; }
	@Override public HShape fill(int r, int g, int b) { super.fill(r, g, b); return this; }
	@Override public HShape fill(int r, int g, int b, int a) { super.fill(r, g, b, a); return this; }
	@Override public HShape noFill() { super.noFill(); return this; }
	@Override public HShape stroke(int clr) { super.stroke(clr); return this; }
	@Override public HShape stroke(int clr, int alpha) { super.stroke(clr, alpha); return this; }
	@Override public HShape stroke(int r, int g, int b) { super.stroke(r, g, b); return this; }
	@Override public HShape stroke(int r, int g, int b, int a) { super.stroke(r, g, b, a); return this; }
	@Override public HShape noStroke() { super.noStroke(); return this; }
	@Override public HShape strokeCap(int type) { super.strokeCap(type); return this; }
	@Override public HShape strokeJoin(int type) { super.strokeJoin(type); return this; }
	@Override public HShape strokeWeight(float f) { super.strokeWeight(f); return this; }
	@Override public HShape stylesChildren(boolean b) { super.stylesChildren(b); return this; }
	@Override public HShape rotation(float deg) { super.rotation(deg); return this; }
	@Override public HShape rotationRad(float rad) { super.rotationRad(rad); return this; }
	@Override public HShape rotate(float deg) { super.rotate(deg); return this; }
	@Override public HShape rotateRad(float rad) { super.rotateRad(rad); return this; }
	@Override public HShape rotationX(float deg) { super.rotationX(deg); return this; }
	@Override public HShape rotationXRad(float rad) { super.rotationXRad(rad); return this; }
	@Override public HShape rotateX(float deg) { super.rotateX(deg); return this; }
	@Override public HShape rotateXRad(float rad) { super.rotateXRad(rad); return this; }
	@Override public HShape rotationY(float deg) { super.rotationY(deg); return this; }
	@Override public HShape rotationYRad(float rad) { super.rotationYRad(rad); return this; }
	@Override public HShape rotateY(float deg) { super.rotateY(deg); return this; }
	@Override public HShape rotateYRad(float rad) { super.rotateYRad(rad); return this; }
	@Override public HShape rotationZ(float deg) { super.rotationZ(deg); return this; }
	@Override public HShape rotationZRad(float rad) { super.rotationZRad(rad); return this; }
	@Override public HShape rotateZ(float deg) { super.rotateZ(deg); return this; }
	@Override public HShape rotateZRad(float rad) { super.rotateZRad(rad); return this; }
	@Override public HShape rotatesChildren(boolean b) { super.rotatesChildren(b); return this; }
	@Override public HShape rotationOnAxis(float deg, float x, float y, float z) { super.rotationOnAxis(deg, x, y, z); return this; }
	@Override public HShape rotationOnAxisRad(float rad, float x, float y, float z) { super.rotationOnAxisRad(rad, x, y, z); return this; }
	@Override public HShape alpha(int a) { super.alpha(a); return this; }
	@Override public HShape alphaPc(float f) { super.alphaPc(f); return this; }
	@Override public HShape visibility(boolean v) { super.visibility(v); return this; }
	@Override public HShape show() { super.show(); return this; }
	@Override public HShape hide() { super.hide(); return this; }
	@Override public HShape alphaShift(int da) { super.alphaShift(da); return this; }
	@Override public HShape alphaShiftPc(float f) { super.alphaShiftPc(f); return this; }
	@Override public HShape extras(HBundle b) { super.extras(b); return this; }
	@Override public HShape obj(String key, Object value) { super.obj(key, value); return this; }
	@Override public HShape num(String key, float value) { super.num(key, value); return this; }
	@Override public HShape bool(String key, boolean value) { super.bool(key, value); return this; }
}
