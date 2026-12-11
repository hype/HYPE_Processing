package hype;

import hype.interfaces.HConstants;
import processing.core.PConstants;
import processing.core.PGraphics;
import hype.interfaces.HColorist;
import hype.extended.colorist.HColorPool;
import processing.core.PImage;

import java.util.ArrayList;

public class HPath extends HDrawable {
	public static final int HANDLE_FILL = 0xFFFF3300;
	public static final int HANDLE_STROKE = 0x80999999;
	public static final float HANDLE_STROKE_WEIGHT = 2;
	public static final float HANDLE_SIZE = 8;
	public HColorist vertexColor;
	public PImage texture;
	private ArrayList<HVertex> vertices;
	private ArrayList<Integer> vertexColors;
	private int mode;
	private boolean drawsHandles;

	public HPath() {
		this(PConstants.PATH);
	}

	public HPath(int modeId) {
		mode = modeId;
		vertices = new ArrayList<HVertex>();
		vertexColors = new ArrayList<Integer>();
	}

	/**
	 * Colors each vertex of this path with the given colorist. Vertex colors
	 * only show with the P3D renderer.
	 */
	public HPath vertexColors(HColorist clr) {
		vertexColor = clr;
		return this;
	}

	/** Returns the colorist set with `vertexColors(clr)`, or null. */
	public HColorist vertexColors() {
		return vertexColor;
	}

	public HPath texture(Object imgArg) {
		texture = H.getImage(imgArg);
		return this;
	}

	@Override
	public HPath createCopy() {
		HPath copy = new HPath(mode);
		copy.copyPropertiesFrom(this);
		copy.drawsHandles = drawsHandles;
		copy.vertexColor = vertexColor;
		copy.texture = texture;
		for (int i = 0; i < numVertices(); ++i) {
			copy.vertices.add(vertex(i).createCopy(copy));
			if (vertexColors.size() > 0) {
				copy.vertexColors.add(vertexColors.get(i));
			}
		}
		return copy;
	}

	public HPath mode(int modeId) {
		mode = modeId;
		return this;
	}

	public int mode() {
		return mode;
	}

	public HPath drawsHandles(boolean b) {
		drawsHandles = b;
		return this;
	}

	public boolean drawsHandles() {
		return drawsHandles;
	}

	public int numVertices() {
		return vertices.size();
	}

	public HVertex vertex(int index) {
		return vertices.get(index);
	}

	public HPath vertex(float x, float y) {
		vertices.add(new HVertex(this).set(x, y));
		return this;
	}

	public HPath vertex(float cx, float cy, float x, float y) {
		vertices.add(new HVertex(this).set(cx, cy, x, y));
		return this;
	}

	public HPath vertex(
			float cx1, float cy1,
			float cx2, float cy2,
			float x, float y
	) {
		vertices.add(new HVertex(this).set(cx1, cy1, cx2, cy2, x, y));
		return this;
	}

	public HPath vertexUV(float u, float v) {
		vertices.add(new HVertex(this).setUV(u, v));
		return this;
	}

	public HPath vertexUV(float cu, float cv, float u, float v) {
		vertices.add(new HVertex(this).setUV(cu, cv, u, v));
		return this;
	}

	public HPath vertexUV(
			float cu1, float cv1,
			float cu2, float cv2,
			float u, float v
	) {
		vertices.add(new HVertex(this).setUV(cu1, cv1, cu2, cv2, u, v));
		return this;
	}

	public HPath adjust() {
		int numv = numVertices();
		float[] minmax = new float[4];

		for (int i = 0; i < numv; ++i) vertex(i).computeMinMax(minmax);

		float offU = -minmax[0], offV = -minmax[1];
		float oldW = width, oldH = height;
		anchorUV(offU, offV).scale(minmax[2] + offU, minmax[3] + offV);

		for (int i = 0; i < numv; ++i) vertex(i).adjust(offU, offV, oldW, oldH);
		return this;
	}

	public HPath endPath() {
		return adjust();
	}

	public HPath reset() {
		size(DEFAULT_WIDTH, DEFAULT_HEIGHT).anchorUV(0, 0);
		return clear();
	}

	public HPath beginPath(int modeId) {
		return reset().mode(modeId);
	}

	public HPath beginPath() {
		return reset();
	}

	public HPath clear() {
		vertices.clear();
		return this;
	}

	public HPath line(float x1, float y1, float x2, float y2) {
		return beginPath(PConstants.PATH)
				.vertex(x1, y1).vertex(x2, y2).endPath();
	}

	public HPath lineUV(float u1, float v1, float u2, float v2) {
		return beginPath(PConstants.PATH)
				.vertexUV(u1, v1).vertexUV(u2, v2).endPath();
	}

	public HPath triangle(int type, int direction) {
		clear().mode(PConstants.POLYGON);

		float ratio = 2;
		switch (type) {
			case HConstants.EQUILATERAL:
				ratio = (float) Math.sin(PConstants.TWO_PI / 6);
				break;
			case HConstants.RIGHT:
				ratio = (float) Math.sin(PConstants.TWO_PI / 8) / HConstants.SQRT2;
				break;
		}

		switch (direction) {
			case HConstants.TOP:
			case HConstants.CENTER_TOP:
				vertexUV(.5f, 0).vertexUV(0, 1).vertexUV(1, 1);
				if (ratio < 2) height(width * ratio).proportional(true);
				break;
			case HConstants.BOTTOM:
			case HConstants.CENTER_BOTTOM:
				vertexUV(.5f, 1).vertexUV(1, 0).vertexUV(0, 0);
				if (ratio < 2) height(width * ratio).proportional(true);
				break;
			case HConstants.RIGHT:
			case HConstants.CENTER_RIGHT:
				vertexUV(1, .5f).vertexUV(0, 0).vertexUV(0, 1);
				if (ratio < 2) width(height * ratio).proportional(true);
				break;
			case HConstants.LEFT:
			case HConstants.CENTER_LEFT:
				vertexUV(0, .5f).vertexUV(1, 1).vertexUV(1, 0);
				if (ratio < 2) width(height * ratio).proportional(true);
				break;
			case HConstants.TOP_LEFT:
				vertexUV(0, 0).vertexUV(0, 1).vertexUV(1, 0);
				break;
			case HConstants.TOP_RIGHT:
				vertexUV(1, 0).vertexUV(0, 0).vertexUV(1, 1);
				break;
			case HConstants.BOTTOM_RIGHT:
				vertexUV(1, 1).vertexUV(0, 1).vertexUV(1, 0);
				break;
			case HConstants.BOTTOM_LEFT:
				vertexUV(0, 1).vertexUV(0, 0).vertexUV(1, 1);
				break;
		}
		return this;
	}

	public HPath polygon(int numEdges) {
		return polygonRad(numEdges, 0);
	}

	public HPath polygon(int numEdges, float startDeg) {
		return polygonRad(numEdges, startDeg * HConstants.D2R);
	}

	public HPath polygonRad(int numEdges, float startRad) {
		clear().mode(PConstants.POLYGON);

		float inc = PConstants.TWO_PI / numEdges;
		for (int i = 0; i < numEdges; ++i) {
			float rad = startRad + inc * i;
			vertexUV(
					0.5f + 0.5f * (float) Math.cos(rad),
					0.5f + 0.5f * (float) Math.sin(rad));
		}
		return this;
	}

	public HPath star(int numEdges, float depth) {
		return starRad(numEdges, depth, 0);
	}

	public HPath star(int numEdges, float depth, float startDeg) {
		return starRad(numEdges, depth, startDeg * HConstants.D2R);
	}

	public HPath starRad(int numEdges, float depth, float startRad) {
		clear().mode(PConstants.POLYGON);

		float inc = PConstants.TWO_PI / numEdges;
		float idepth2 = (1 - depth) * 0.5f;
		for (int i = 0; i < numEdges; ++i) {
			float rad = startRad + inc * i;
			vertexUV(
					0.5f + 0.5f * (float) Math.cos(rad),
					0.5f + 0.5f * (float) Math.sin(rad));
			rad += inc / 2;
			vertexUV(
					0.5f + idepth2 * (float) Math.cos(rad),
					0.5f + idepth2 * (float) Math.sin(rad));
		}
		return this;
	}

	@Override
	public boolean containsRel(float relX, float relY) {
		int numv = numVertices();

		if (numv <= 0) return false;
		if (width == 0) return (relX == 0) && (0 < relY && relY < height);
		if (height == 0) return (relY == 0) && (0 < relX && relX < width);
		if (!super.containsRel(relX, relY)) return false;

		boolean openPath = false;

		switch (mode) {
			case PConstants.POINTS:
				for (int i = 0; i < numv; ++i) {
					HVertex cur = vertex(i);
					if (cur.u() == relX / width && cur.v() == relY / height) return true;
				}
				return false;
			case PConstants.PATH:
				openPath = true;
				if (HColors.isTransparent(fill)) {
					HVertex prev = vertex(openPath ? 0 : numv - 1);
					for (int i = (openPath ? 1 : 0); i < numv; ++i) {
						HVertex cur = vertex(i);
						if (cur.inLine(prev, relX, relY)) return true;
						prev = cur;
						if (openPath) openPath = false;
					}
					return false;
				}
			default:
				float u = relX / width; // TODO remove these, use relX,relY
				float v = relY / height; //
				boolean isIn = false;
				HVertex prev = vertex(numv - 1);
				HVertex pprev = vertex(numv > 1 ? numv - 2 : 0);

				for (int i = 0; i < numv; ++i) {
					HVertex cur = vertex(i);
					if (cur.intersectTest(pprev, prev, u, v, openPath)) isIn = !isIn;
					pprev = prev;
					prev = cur;
					if (openPath) openPath = false;
				}
				return isIn;
		}
	}

	@Override
	public void drawPrimitive(PGraphics g, boolean usesZ, float drawX, float drawY, float alphaPc) {
		int numv = numVertices();
		if (numv <= 0) return;
		applyStyle(g, alphaPc);

		boolean drawsLines = (mode != PConstants.POINTS);
		boolean isPolygon = (mode == PConstants.POLYGON && numv > 2);
		boolean isSimple = true;

		if (isSimple && texture != null) {
			g.textureMode(g.NORMAL);
		}

		if (drawsLines) g.beginShape();
		else g.beginShape(PConstants.POINTS);

		if (isSimple && texture != null) {
			g.texture(texture);
			g.noStroke();
			g.tint(fill, 255 * Math.round(alphaPc));
		}

		int itrs = (isPolygon) ? numv + 1 : numv;
		for (int i = 0; i < itrs; ++i) {
			HVertex v = vertex(i < numv ? i : 0);

			if (vertexColor instanceof HColorPool) {
				HColorPool c = (HColorPool) vertexColor;
				if (vertexColors.size() <= numv) {
					vertexColors.add(c.getColor());
				}
				v.vertexPoolColor = vertexColors.get(i);
			}

			v.draw(g, drawX, drawY, isSimple);

			if (isSimple && drawsLines) isSimple = false;
		}

		if (isPolygon) g.endShape(PConstants.CLOSE);
		else g.endShape();

		if (drawsHandles && drawsLines) {
			HVertex prev = vertex(isPolygon ? numv - 1 : 0);
			for (int i = (isPolygon ? 0 : 1); i < numv; ++i) {
				HVertex cur = vertex(i);
				cur.drawHandles(g, prev, drawX, drawY);
				prev = cur;
			}
		}
	}

	// ---------------------------------------------------------------
	// Generated: the chainable setters, re-declared so they hand back
	// HPath instead of HDrawable. A chain keeps its own type, so no cast is
	// needed. Each one only calls the original. Do not edit by hand.
	// ---------------------------------------------------------------

	@Override public HPath loc(float newX, float newY) { super.loc(newX, newY); return this; }
	@Override public HPath loc(float newX, float newY, float newZ) { super.loc(newX, newY, newZ); return this; }
	@Override public HPath loc(processing.core.PVector pt) { super.loc(pt); return this; }
	@Override public HPath x(float newX) { super.x(newX); return this; }
	@Override public HPath y(float newY) { super.y(newY); return this; }
	@Override public HPath z(float newZ) { super.z(newZ); return this; }
	@Override public HPath move(float dx, float dy) { super.move(dx, dy); return this; }
	@Override public HPath move(float dx, float dy, float dz) { super.move(dx, dy, dz); return this; }
	@Override public HPath locAt(int where) { super.locAt(where); return this; }
	@Override public HPath anchor(float pxX, float pxY) { super.anchor(pxX, pxY); return this; }
	@Override public HPath anchor(processing.core.PVector pt) { super.anchor(pt); return this; }
	@Override public HPath anchorX(float pxX) { super.anchorX(pxX); return this; }
	@Override public HPath anchorY(float pxY) { super.anchorY(pxY); return this; }
	@Override public HPath anchorUV(float u, float v) { super.anchorUV(u, v); return this; }
	@Override public HPath anchorU(float u) { super.anchorU(u); return this; }
	@Override public HPath anchorV(float v) { super.anchorV(v); return this; }
	@Override public HPath anchorAt(int where) { super.anchorAt(where); return this; }
	@Override public HPath size(float w, float h) { super.size(w, h); return this; }
	@Override public HPath size(float s) { super.size(s); return this; }
	@Override public HPath size(processing.core.PVector s) { super.size(s); return this; }
	@Override public HPath width(float w) { super.width(w); return this; }
	@Override public HPath height(float h) { super.height(h); return this; }
	@Override public HPath scale(float s) { super.scale(s); return this; }
	@Override public HPath scale(float sw, float sh) { super.scale(sw, sh); return this; }
	@Override public HPath proportional(boolean b) { super.proportional(b); return this; }
	@Override public HPath transformsChildren(boolean b) { super.transformsChildren(b); return this; }
	@Override public HPath fill(int clr) { super.fill(clr); return this; }
	@Override public HPath fill(int clr, int alpha) { super.fill(clr, alpha); return this; }
	@Override public HPath fill(int r, int g, int b) { super.fill(r, g, b); return this; }
	@Override public HPath fill(int r, int g, int b, int a) { super.fill(r, g, b, a); return this; }
	@Override public HPath noFill() { super.noFill(); return this; }
	@Override public HPath stroke(int clr) { super.stroke(clr); return this; }
	@Override public HPath stroke(int clr, int alpha) { super.stroke(clr, alpha); return this; }
	@Override public HPath stroke(int r, int g, int b) { super.stroke(r, g, b); return this; }
	@Override public HPath stroke(int r, int g, int b, int a) { super.stroke(r, g, b, a); return this; }
	@Override public HPath noStroke() { super.noStroke(); return this; }
	@Override public HPath strokeCap(int type) { super.strokeCap(type); return this; }
	@Override public HPath strokeJoin(int type) { super.strokeJoin(type); return this; }
	@Override public HPath strokeWeight(float f) { super.strokeWeight(f); return this; }
	@Override public HPath stylesChildren(boolean b) { super.stylesChildren(b); return this; }
	@Override public HPath rotation(float deg) { super.rotation(deg); return this; }
	@Override public HPath rotationRad(float rad) { super.rotationRad(rad); return this; }
	@Override public HPath rotate(float deg) { super.rotate(deg); return this; }
	@Override public HPath rotateRad(float rad) { super.rotateRad(rad); return this; }
	@Override public HPath rotationX(float deg) { super.rotationX(deg); return this; }
	@Override public HPath rotationXRad(float rad) { super.rotationXRad(rad); return this; }
	@Override public HPath rotateX(float deg) { super.rotateX(deg); return this; }
	@Override public HPath rotateXRad(float rad) { super.rotateXRad(rad); return this; }
	@Override public HPath rotationY(float deg) { super.rotationY(deg); return this; }
	@Override public HPath rotationYRad(float rad) { super.rotationYRad(rad); return this; }
	@Override public HPath rotateY(float deg) { super.rotateY(deg); return this; }
	@Override public HPath rotateYRad(float rad) { super.rotateYRad(rad); return this; }
	@Override public HPath rotationZ(float deg) { super.rotationZ(deg); return this; }
	@Override public HPath rotationZRad(float rad) { super.rotationZRad(rad); return this; }
	@Override public HPath rotateZ(float deg) { super.rotateZ(deg); return this; }
	@Override public HPath rotateZRad(float rad) { super.rotateZRad(rad); return this; }
	@Override public HPath rotatesChildren(boolean b) { super.rotatesChildren(b); return this; }
	@Override public HPath rotationOnAxis(float deg, float x, float y, float z) { super.rotationOnAxis(deg, x, y, z); return this; }
	@Override public HPath rotationOnAxisRad(float rad, float x, float y, float z) { super.rotationOnAxisRad(rad, x, y, z); return this; }
	@Override public HPath alpha(int a) { super.alpha(a); return this; }
	@Override public HPath alphaPc(float f) { super.alphaPc(f); return this; }
	@Override public HPath visibility(boolean v) { super.visibility(v); return this; }
	@Override public HPath show() { super.show(); return this; }
	@Override public HPath hide() { super.hide(); return this; }
	@Override public HPath alphaShift(int da) { super.alphaShift(da); return this; }
	@Override public HPath alphaShiftPc(float f) { super.alphaShiftPc(f); return this; }
	@Override public HPath extras(HBundle b) { super.extras(b); return this; }
	@Override public HPath obj(String key, Object value) { super.obj(key, value); return this; }
	@Override public HPath num(String key, float value) { super.num(key, value); return this; }
	@Override public HPath bool(String key, boolean value) { super.bool(key, value); return this; }
}
