package hype;

import processing.core.PConstants;
import processing.core.PGraphics;
import processing.core.PImage;

import static processing.core.PApplet.cos;
import static processing.core.PApplet.sin;
import static processing.core.PApplet.radians;

public class HCylinder extends HDrawable3D {

	float radiusTop;
	float radiusBottom;
	boolean drawTop;
	boolean drawBottom;
	boolean strokeSides;
	int numSides;

	PImage txt;
	PGraphics txtPG;
	boolean isPgTexture;
	boolean useTexture = false;

	public HCylinder() {

		radiusTop = 0.5f;
		radiusBottom = 0.5f;
		drawTop = true;
		drawBottom = true;
		strokeSides = false;

		numSides = 72;//default to a smoothish cylinder
		
	}

	@Override
	public HCylinder createCopy() {
		HCylinder copy = new HCylinder();
		copy.copyPropertiesFrom(this);
		copy.depth = depth;
		copy.radiusTop = radiusTop;
		copy.radiusBottom = radiusBottom;
		copy.drawTop = drawTop;
		copy.drawBottom = drawBottom;
		copy.numSides = numSides;
		copy.strokeSides = strokeSides;

		copy.txt = txt;
		copy.txtPG = txtPG;
		copy.useTexture = useTexture;
		copy.isPgTexture = isPgTexture;
		return copy;
	}

	public HCylinder sides(int i) {
		if (i < 3) i = 3;//don't allow less than 3 sides or it's not a cylinder shape
		numSides = i;
		return this;
	}

	public int sides() {
		return numSides;
	}

	public HCylinder drawTop(boolean b) {
		drawTop = b;
		return this;
	}

	public HCylinder drawBottom(boolean b) {
		drawBottom = b;
		return this;
	}

	public boolean drawTop() {
		return drawTop;
	}

	public boolean drawBottom() {
		return drawBottom;
	}

	public HCylinder strokeSides(boolean b) {
		strokeSides = b;
		return this;
	}

	public boolean strokeSides() {
		return strokeSides;
	}


	public HCylinder topRadius(float f) {
		radiusTop = f;
		return this;
	}

	public HCylinder bottomRadius(float f) {
		radiusBottom = f;
		return this;
	}

	public float topRadius() {
		return radiusTop;
	}

	public float bottomRadius() {
		return radiusBottom;
	}



	public HCylinder texture(PGraphics imgArg) {
		txtPG = imgArg;
		isPgTexture = true;
		useTexture = true;
		return this;
	}

	public HCylinder texture(Object imgArg) {
		txt = H.getImage(imgArg);
		isPgTexture = false;
		useTexture = true;
		return this;
	}



	@Override
	public void drawPrimitive(PGraphics g, boolean usesZ, float drawX, float drawY, float alphaPc) {
		
		applyStyle(g, alphaPc);
		
		g.pushMatrix();
			g.translate(drawX, drawY, -anchorZ());
			g.scale(width,height,depth);

			//scale the strokeWeight back down so it appears normal on screen
			float sw = (float) 1.0/width * strokeWeight;

			float angle = 0.0f;
			float angleInc = PConstants.TWO_PI / numSides;

			//top plane
			if (drawTop == true && radiusTop != 0.0f) {
				angle = 0.0f;
				g.beginShape();
				g.strokeWeight(sw);

				for(int i = 0; i <= numSides; i++) {
					float x = radiusTop * cos(angle);
					float z = radiusTop * sin(angle);

					g.vertex(x, -0.5f, z);
					angle += angleInc;
				}
				g.endShape(PConstants.CLOSE);
			}

			//bottom plane
			if (drawBottom == true && radiusBottom != 0.0f) {
				angle = 0.0f;
				g.beginShape();
				g.strokeWeight(sw);

				for(int i = 0; i <= numSides; i++) {
					float x = radiusBottom * cos(angle);
					float z = radiusBottom * sin(angle);

					g.vertex(x, 0.5f, z);
					angle += angleInc;
				}
				g.endShape(PConstants.CLOSE);
			}

			//sides
			angle = 0.0f;
			g.beginShape(PConstants.QUAD_STRIP);
			
			if (strokeSides == true)
				g.strokeWeight(sw);
			else
				g.noStroke();


			if (useTexture == true) {

				g.tint(fill);
				g.textureMode(PConstants.NORMAL);
				if (isPgTexture == true) {
					g.texture(txtPG);
				} else {
					g.texture(txt);
				}
			}

			for(int i = 0; i <= numSides; i++) {
				float xTop = radiusTop * cos(angle);
				float zTop = radiusTop * sin(angle);

				float xBottom = radiusBottom * cos(angle);
				float zBottom = radiusBottom * sin(angle);

				float txtX = 1.0f / numSides * i;

				g.vertex(xTop, -0.5f, zTop, txtX, 0);
				g.vertex(xBottom, 0.5f, zBottom, txtX, 1);

				//we minus here because we want the texture facing the outside of the cylinder
				//if we use += the verts are drawn with the texture facing the inside
				angle -= angleInc;
			}
			g.endShape();



		g.popMatrix();
	}

	// ---------------------------------------------------------------
	// Generated: the chainable setters, re-declared so they hand back
	// HCylinder instead of HDrawable3D. A chain keeps its own type, so no cast is
	// needed. Each one only calls the original. Do not edit by hand.
	// ---------------------------------------------------------------

	@Override public HCylinder loc(float newX, float newY) { super.loc(newX, newY); return this; }
	@Override public HCylinder loc(float newX, float newY, float newZ) { super.loc(newX, newY, newZ); return this; }
	@Override public HCylinder loc(processing.core.PVector pt) { super.loc(pt); return this; }
	@Override public HCylinder x(float newX) { super.x(newX); return this; }
	@Override public HCylinder y(float newY) { super.y(newY); return this; }
	@Override public HCylinder z(float newZ) { super.z(newZ); return this; }
	@Override public HCylinder move(float dx, float dy) { super.move(dx, dy); return this; }
	@Override public HCylinder move(float dx, float dy, float dz) { super.move(dx, dy, dz); return this; }
	@Override public HCylinder locAt(int where) { super.locAt(where); return this; }
	@Override public HCylinder anchor(float pxX, float pxY) { super.anchor(pxX, pxY); return this; }
	@Override public HCylinder anchor(processing.core.PVector pt) { super.anchor(pt); return this; }
	@Override public HCylinder anchorX(float pxX) { super.anchorX(pxX); return this; }
	@Override public HCylinder anchorY(float pxY) { super.anchorY(pxY); return this; }
	@Override public HCylinder anchorUV(float u, float v) { super.anchorUV(u, v); return this; }
	@Override public HCylinder anchorU(float u) { super.anchorU(u); return this; }
	@Override public HCylinder anchorV(float v) { super.anchorV(v); return this; }
	@Override public HCylinder size(float w, float h) { super.size(w, h); return this; }
	@Override public HCylinder width(float w) { super.width(w); return this; }
	@Override public HCylinder height(float h) { super.height(h); return this; }
	@Override public HCylinder scale(float sw, float sh) { super.scale(sw, sh); return this; }
	@Override public HCylinder proportional(boolean b) { super.proportional(b); return this; }
	@Override public HCylinder transformsChildren(boolean b) { super.transformsChildren(b); return this; }
	@Override public HCylinder fill(int clr) { super.fill(clr); return this; }
	@Override public HCylinder fill(int clr, int alpha) { super.fill(clr, alpha); return this; }
	@Override public HCylinder fill(int r, int g, int b) { super.fill(r, g, b); return this; }
	@Override public HCylinder fill(int r, int g, int b, int a) { super.fill(r, g, b, a); return this; }
	@Override public HCylinder noFill() { super.noFill(); return this; }
	@Override public HCylinder stroke(int clr) { super.stroke(clr); return this; }
	@Override public HCylinder stroke(int clr, int alpha) { super.stroke(clr, alpha); return this; }
	@Override public HCylinder stroke(int r, int g, int b) { super.stroke(r, g, b); return this; }
	@Override public HCylinder stroke(int r, int g, int b, int a) { super.stroke(r, g, b, a); return this; }
	@Override public HCylinder noStroke() { super.noStroke(); return this; }
	@Override public HCylinder strokeCap(int type) { super.strokeCap(type); return this; }
	@Override public HCylinder strokeJoin(int type) { super.strokeJoin(type); return this; }
	@Override public HCylinder strokeWeight(float f) { super.strokeWeight(f); return this; }
	@Override public HCylinder stylesChildren(boolean b) { super.stylesChildren(b); return this; }
	@Override public HCylinder rotation(float deg) { super.rotation(deg); return this; }
	@Override public HCylinder rotationRad(float rad) { super.rotationRad(rad); return this; }
	@Override public HCylinder rotate(float deg) { super.rotate(deg); return this; }
	@Override public HCylinder rotateRad(float rad) { super.rotateRad(rad); return this; }
	@Override public HCylinder rotationX(float deg) { super.rotationX(deg); return this; }
	@Override public HCylinder rotationXRad(float rad) { super.rotationXRad(rad); return this; }
	@Override public HCylinder rotateX(float deg) { super.rotateX(deg); return this; }
	@Override public HCylinder rotateXRad(float rad) { super.rotateXRad(rad); return this; }
	@Override public HCylinder rotationY(float deg) { super.rotationY(deg); return this; }
	@Override public HCylinder rotationYRad(float rad) { super.rotationYRad(rad); return this; }
	@Override public HCylinder rotateY(float deg) { super.rotateY(deg); return this; }
	@Override public HCylinder rotateYRad(float rad) { super.rotateYRad(rad); return this; }
	@Override public HCylinder rotationZ(float deg) { super.rotationZ(deg); return this; }
	@Override public HCylinder rotationZRad(float rad) { super.rotationZRad(rad); return this; }
	@Override public HCylinder rotateZ(float deg) { super.rotateZ(deg); return this; }
	@Override public HCylinder rotateZRad(float rad) { super.rotateZRad(rad); return this; }
	@Override public HCylinder rotatesChildren(boolean b) { super.rotatesChildren(b); return this; }
	@Override public HCylinder rotationOnAxis(float deg, float x, float y, float z) { super.rotationOnAxis(deg, x, y, z); return this; }
	@Override public HCylinder rotationOnAxisRad(float rad, float x, float y, float z) { super.rotationOnAxisRad(rad, x, y, z); return this; }
	@Override public HCylinder alpha(int a) { super.alpha(a); return this; }
	@Override public HCylinder alphaPc(float f) { super.alphaPc(f); return this; }
	@Override public HCylinder visibility(boolean v) { super.visibility(v); return this; }
	@Override public HCylinder show() { super.show(); return this; }
	@Override public HCylinder hide() { super.hide(); return this; }
	@Override public HCylinder alphaShift(int da) { super.alphaShift(da); return this; }
	@Override public HCylinder alphaShiftPc(float f) { super.alphaShiftPc(f); return this; }
	@Override public HCylinder extras(HBundle b) { super.extras(b); return this; }
	@Override public HCylinder obj(String key, Object value) { super.obj(key, value); return this; }
	@Override public HCylinder num(String key, float value) { super.num(key, value); return this; }
	@Override public HCylinder bool(String key, boolean value) { super.bool(key, value); return this; }
	@Override public HCylinder size(float s) { super.size(s); return this; }
	@Override public HCylinder size(processing.core.PVector s) { super.size(s); return this; }
	@Override public HCylinder size(float w, float h, float d) { super.size(w, h, d); return this; }
	@Override public HCylinder depth(float f) { super.depth(f); return this; }
	@Override public HCylinder scale(float s) { super.scale(s); return this; }
	@Override public HCylinder scale(float sw, float sh, float sd) { super.scale(sw, sh, sd); return this; }
	@Override public HCylinder anchor(float ancx, float ancy, float ancz) { super.anchor(ancx, ancy, ancz); return this; }
	@Override public HCylinder anchorAt(int where) { super.anchorAt(where); return this; }
	@Override public HCylinder anchorZ(float f) { super.anchorZ(f); return this; }
	@Override public HCylinder anchorW(float f) { super.anchorW(f); return this; }
}
