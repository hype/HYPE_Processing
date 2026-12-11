/*
	Icoshedron vertex points/faces positioning taken from:
	http://blog.andreaskahler.com/2009/06/creating-icosphere-mesh-in-code.html 
*/
package hype;

import processing.core.PConstants;
import processing.core.PGraphics;
import processing.core.PVector;
import java.util.ArrayList;

public class HIcosahedron extends HDrawable3D {

	ArrayList<PVector> v;

	public HIcosahedron() {
		depth = DEFAULT_DEPTH;//not sure I need this?

		v = new ArrayList<PVector>();

		float t = 1.61803399f / 2.0f;//half golden ration to make icos unit radius .5

		v.add(new PVector(-0.5f,  t,  0));
		v.add(new PVector( 0.5f,  t,  0));
		v.add(new PVector(-0.5f, -t,  0));
		v.add(new PVector( 0.5f, -t,  0));
		v.add(new PVector( 0, -0.5f,  t));
		v.add(new PVector( 0,  0.5f,  t));
		v.add(new PVector( 0, -0.5f, -t));
		v.add(new PVector( 0,  0.5f, -t));
		v.add(new PVector( t,  0, -0.5f));
		v.add(new PVector( t,  0,  0.5f));
		v.add(new PVector(-t,  0, -0.5f));
		v.add(new PVector(-t,  0,  0.5f));
	}


	@Override
	public HIcosahedron createCopy() {
		HIcosahedron copy = new HIcosahedron();
		copy.copyPropertiesFrom(this);
		copy.depth = depth;
		copy.anchorW = anchorW;
		copy.v = v;
		return copy;
	}


	@Override
	public void drawPrimitive(PGraphics g, boolean usesZ, float drawX, float drawY, float alphaPc) {
		applyStyle(g, alphaPc);
		g.pushMatrix();
			g.translate(drawX, drawY, -anchorZ());
			g.scale(width,height,depth);

			//scale the strokeWeight back down so it appears normal on screen
			float sw = (float) 1.0/width * strokeWeight;
			g.strokeWeight(sw);
			
			g.beginShape(PConstants.TRIANGLES);

				// 5 faces around point 0
				g.vertex(v.get(0).x, v.get(0).y, v.get(0).z);
				g.vertex(v.get(11).x, v.get(11).y, v.get(11).z);
				g.vertex(v.get(5).x, v.get(5).y, v.get(5).z);

				g.vertex(v.get(0).x, v.get(0).y, v.get(0).z);
				g.vertex(v.get(5).x, v.get(5).y, v.get(5).z);
				g.vertex(v.get(1).x, v.get(1).y, v.get(1).z);

				g.vertex(v.get(0).x, v.get(0).y, v.get(0).z);
				g.vertex(v.get(1).x, v.get(1).y, v.get(1).z);
				g.vertex(v.get(7).x, v.get(7).y, v.get(7).z);

				g.vertex(v.get(0).x, v.get(0).y, v.get(0).z);
				g.vertex(v.get(7).x, v.get(7).y, v.get(7).z);
				g.vertex(v.get(10).x, v.get(10).y, v.get(10).z);

				g.vertex(v.get(0).x, v.get(0).y, v.get(0).z);
				g.vertex(v.get(10).x, v.get(10).y, v.get(10).z);
				g.vertex(v.get(11).x, v.get(11).y, v.get(11).z);

				// 5 adjacent faces
				g.vertex(v.get(1).x, v.get(1).y, v.get(1).z);
				g.vertex(v.get(5).x, v.get(5).y, v.get(5).z);
				g.vertex(v.get(9).x, v.get(9).y, v.get(9).z);

				g.vertex(v.get(5).x, v.get(5).y, v.get(5).z);
				g.vertex(v.get(11).x, v.get(11).y, v.get(11).z);
				g.vertex(v.get(4).x, v.get(4).y, v.get(4).z);

				g.vertex(v.get(11).x, v.get(11).y, v.get(11).z);
				g.vertex(v.get(10).x, v.get(10).y, v.get(10).z);
				g.vertex(v.get(2).x, v.get(2).y, v.get(2).z);

				g.vertex(v.get(10).x, v.get(10).y, v.get(10).z);
				g.vertex(v.get(7).x, v.get(7).y, v.get(7).z);
				g.vertex(v.get(6).x, v.get(6).y, v.get(6).z);

				g.vertex(v.get(7).x, v.get(7).y, v.get(7).z);
				g.vertex(v.get(1).x, v.get(1).y, v.get(1).z);
				g.vertex(v.get(8).x, v.get(8).y, v.get(8).z);

				// 5 faces around point 3
				g.vertex(v.get(3).x, v.get(3).y, v.get(3).z);
				g.vertex(v.get(9).x, v.get(9).y, v.get(9).z);
				g.vertex(v.get(4).x, v.get(4).y, v.get(4).z);

				g.vertex(v.get(3).x, v.get(3).y, v.get(3).z);
				g.vertex(v.get(4).x, v.get(4).y, v.get(4).z);
				g.vertex(v.get(2).x, v.get(2).y, v.get(2).z);

				g.vertex(v.get(3).x, v.get(3).y, v.get(3).z);
				g.vertex(v.get(2).x, v.get(2).y, v.get(2).z);
				g.vertex(v.get(6).x, v.get(6).y, v.get(6).z);

				g.vertex(v.get(3).x, v.get(3).y, v.get(3).z);
				g.vertex(v.get(6).x, v.get(6).y, v.get(6).z);
				g.vertex(v.get(8).x, v.get(8).y, v.get(8).z);

				g.vertex(v.get(3).x, v.get(3).y, v.get(3).z);
				g.vertex(v.get(8).x, v.get(8).y, v.get(8).z);
				g.vertex(v.get(9).x, v.get(9).y, v.get(9).z);

				// 5 adjacent faces
				g.vertex(v.get(4).x, v.get(4).y, v.get(4).z);
				g.vertex(v.get(9).x, v.get(9).y, v.get(9).z);
				g.vertex(v.get(5).x, v.get(5).y, v.get(5).z);

				g.vertex(v.get(2).x, v.get(2).y, v.get(2).z);
				g.vertex(v.get(4).x, v.get(4).y, v.get(4).z);
				g.vertex(v.get(11).x, v.get(11).y, v.get(11).z);

				g.vertex(v.get(6).x, v.get(6).y, v.get(6).z);
				g.vertex(v.get(2).x, v.get(2).y, v.get(2).z);
				g.vertex(v.get(10).x, v.get(10).y, v.get(10).z);

				g.vertex(v.get(8).x, v.get(8).y, v.get(8).z);
				g.vertex(v.get(6).x, v.get(6).y, v.get(6).z);
				g.vertex(v.get(7).x, v.get(7).y, v.get(7).z);

				g.vertex(v.get(9).x, v.get(9).y, v.get(9).z);
				g.vertex(v.get(8).x, v.get(8).y, v.get(8).z);
				g.vertex(v.get(1).x, v.get(1).y, v.get(1).z);

			g.endShape(PConstants.CLOSE);

		g.popMatrix();
	}

	// ---------------------------------------------------------------
	// Generated: the chainable setters, re-declared so they hand back
	// HIcosahedron instead of HDrawable3D. A chain keeps its own type, so no cast is
	// needed. Each one only calls the original. Do not edit by hand.
	// ---------------------------------------------------------------

	@Override public HIcosahedron loc(float newX, float newY) { super.loc(newX, newY); return this; }
	@Override public HIcosahedron loc(float newX, float newY, float newZ) { super.loc(newX, newY, newZ); return this; }
	@Override public HIcosahedron loc(processing.core.PVector pt) { super.loc(pt); return this; }
	@Override public HIcosahedron x(float newX) { super.x(newX); return this; }
	@Override public HIcosahedron y(float newY) { super.y(newY); return this; }
	@Override public HIcosahedron z(float newZ) { super.z(newZ); return this; }
	@Override public HIcosahedron move(float dx, float dy) { super.move(dx, dy); return this; }
	@Override public HIcosahedron move(float dx, float dy, float dz) { super.move(dx, dy, dz); return this; }
	@Override public HIcosahedron locAt(int where) { super.locAt(where); return this; }
	@Override public HIcosahedron anchor(float pxX, float pxY) { super.anchor(pxX, pxY); return this; }
	@Override public HIcosahedron anchor(processing.core.PVector pt) { super.anchor(pt); return this; }
	@Override public HIcosahedron anchorX(float pxX) { super.anchorX(pxX); return this; }
	@Override public HIcosahedron anchorY(float pxY) { super.anchorY(pxY); return this; }
	@Override public HIcosahedron anchorUV(float u, float v) { super.anchorUV(u, v); return this; }
	@Override public HIcosahedron anchorU(float u) { super.anchorU(u); return this; }
	@Override public HIcosahedron anchorV(float v) { super.anchorV(v); return this; }
	@Override public HIcosahedron size(float w, float h) { super.size(w, h); return this; }
	@Override public HIcosahedron width(float w) { super.width(w); return this; }
	@Override public HIcosahedron height(float h) { super.height(h); return this; }
	@Override public HIcosahedron scale(float sw, float sh) { super.scale(sw, sh); return this; }
	@Override public HIcosahedron proportional(boolean b) { super.proportional(b); return this; }
	@Override public HIcosahedron transformsChildren(boolean b) { super.transformsChildren(b); return this; }
	@Override public HIcosahedron fill(int clr) { super.fill(clr); return this; }
	@Override public HIcosahedron fill(int clr, int alpha) { super.fill(clr, alpha); return this; }
	@Override public HIcosahedron fill(int r, int g, int b) { super.fill(r, g, b); return this; }
	@Override public HIcosahedron fill(int r, int g, int b, int a) { super.fill(r, g, b, a); return this; }
	@Override public HIcosahedron noFill() { super.noFill(); return this; }
	@Override public HIcosahedron stroke(int clr) { super.stroke(clr); return this; }
	@Override public HIcosahedron stroke(int clr, int alpha) { super.stroke(clr, alpha); return this; }
	@Override public HIcosahedron stroke(int r, int g, int b) { super.stroke(r, g, b); return this; }
	@Override public HIcosahedron stroke(int r, int g, int b, int a) { super.stroke(r, g, b, a); return this; }
	@Override public HIcosahedron noStroke() { super.noStroke(); return this; }
	@Override public HIcosahedron strokeCap(int type) { super.strokeCap(type); return this; }
	@Override public HIcosahedron strokeJoin(int type) { super.strokeJoin(type); return this; }
	@Override public HIcosahedron strokeWeight(float f) { super.strokeWeight(f); return this; }
	@Override public HIcosahedron stylesChildren(boolean b) { super.stylesChildren(b); return this; }
	@Override public HIcosahedron rotation(float deg) { super.rotation(deg); return this; }
	@Override public HIcosahedron rotationRad(float rad) { super.rotationRad(rad); return this; }
	@Override public HIcosahedron rotate(float deg) { super.rotate(deg); return this; }
	@Override public HIcosahedron rotateRad(float rad) { super.rotateRad(rad); return this; }
	@Override public HIcosahedron rotationX(float deg) { super.rotationX(deg); return this; }
	@Override public HIcosahedron rotationXRad(float rad) { super.rotationXRad(rad); return this; }
	@Override public HIcosahedron rotateX(float deg) { super.rotateX(deg); return this; }
	@Override public HIcosahedron rotateXRad(float rad) { super.rotateXRad(rad); return this; }
	@Override public HIcosahedron rotationY(float deg) { super.rotationY(deg); return this; }
	@Override public HIcosahedron rotationYRad(float rad) { super.rotationYRad(rad); return this; }
	@Override public HIcosahedron rotateY(float deg) { super.rotateY(deg); return this; }
	@Override public HIcosahedron rotateYRad(float rad) { super.rotateYRad(rad); return this; }
	@Override public HIcosahedron rotationZ(float deg) { super.rotationZ(deg); return this; }
	@Override public HIcosahedron rotationZRad(float rad) { super.rotationZRad(rad); return this; }
	@Override public HIcosahedron rotateZ(float deg) { super.rotateZ(deg); return this; }
	@Override public HIcosahedron rotateZRad(float rad) { super.rotateZRad(rad); return this; }
	@Override public HIcosahedron rotatesChildren(boolean b) { super.rotatesChildren(b); return this; }
	@Override public HIcosahedron rotationOnAxis(float deg, float x, float y, float z) { super.rotationOnAxis(deg, x, y, z); return this; }
	@Override public HIcosahedron rotationOnAxisRad(float rad, float x, float y, float z) { super.rotationOnAxisRad(rad, x, y, z); return this; }
	@Override public HIcosahedron alpha(int a) { super.alpha(a); return this; }
	@Override public HIcosahedron alphaPc(float f) { super.alphaPc(f); return this; }
	@Override public HIcosahedron visibility(boolean v) { super.visibility(v); return this; }
	@Override public HIcosahedron show() { super.show(); return this; }
	@Override public HIcosahedron hide() { super.hide(); return this; }
	@Override public HIcosahedron alphaShift(int da) { super.alphaShift(da); return this; }
	@Override public HIcosahedron alphaShiftPc(float f) { super.alphaShiftPc(f); return this; }
	@Override public HIcosahedron extras(HBundle b) { super.extras(b); return this; }
	@Override public HIcosahedron obj(String key, Object value) { super.obj(key, value); return this; }
	@Override public HIcosahedron num(String key, float value) { super.num(key, value); return this; }
	@Override public HIcosahedron bool(String key, boolean value) { super.bool(key, value); return this; }
	@Override public HIcosahedron size(float s) { super.size(s); return this; }
	@Override public HIcosahedron size(processing.core.PVector s) { super.size(s); return this; }
	@Override public HIcosahedron size(float w, float h, float d) { super.size(w, h, d); return this; }
	@Override public HIcosahedron depth(float f) { super.depth(f); return this; }
	@Override public HIcosahedron scale(float s) { super.scale(s); return this; }
	@Override public HIcosahedron scale(float sw, float sh, float sd) { super.scale(sw, sh, sd); return this; }
	@Override public HIcosahedron anchor(float ancx, float ancy, float ancz) { super.anchor(ancx, ancy, ancz); return this; }
	@Override public HIcosahedron anchorAt(int where) { super.anchorAt(where); return this; }
	@Override public HIcosahedron anchorZ(float f) { super.anchorZ(f); return this; }
	@Override public HIcosahedron anchorW(float f) { super.anchorW(f); return this; }
}
