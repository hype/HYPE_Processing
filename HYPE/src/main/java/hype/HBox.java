package hype;

import processing.core.PConstants;
import processing.core.PGraphics;
import processing.core.PImage;

public class HBox extends HDrawable3D {

	PImage[] txt;
	PGraphics[] txtPG;
	boolean[] isPgTexture;
	boolean useTexture = false;

	@Override
	public HBox createCopy() {
		HBox copy = new HBox();
		copy.copyPropertiesFrom(this);
		copy.depth = depth;
		copy.anchorW = anchorW;
		copy.txt = txt;
		copy.txtPG = txtPG;
		copy.useTexture = useTexture;
		copy.isPgTexture = isPgTexture;
		return copy;
	}

	public HBox texture(Object imgArg) {
		return textureTop(imgArg);
	}

	public HBox textureTop(Object imgArg) {
		if (useTexture == false) {
			initTexture(false, 6, imgArg);
		}
		return texture(imgArg, 0);
	}
	public HBox textureBottom(Object imgArg) {
		if (useTexture == false) {
			initTexture(false, 6, imgArg);
		}
		return texture(imgArg, 5);
	}
	public HBox textureFront(Object imgArg) {
		if (useTexture == false) {
			initTexture(false, 6, imgArg);
		}
		return texture(imgArg, 1);
	}
	public HBox textureBack(Object imgArg) {
		if (useTexture == false) {
			initTexture(false, 6, imgArg);
		}
		return texture(imgArg, 4);
	}
	public HBox textureLeft(Object imgArg) {
		if (useTexture == false) {
			initTexture(false, 6, imgArg);
		}
		return texture(imgArg, 2);
	}
	public HBox textureRight(Object imgArg) {
		if (useTexture == false) {
			initTexture(false, 6, imgArg);
		}
		return texture(imgArg, 3);
	}




	public HBox texture(PGraphics imgArg) {
		return textureTop(imgArg);
	}

	public HBox textureTop(PGraphics imgArg) {
		if (useTexture == false) {
			initTexture(true, 6, imgArg);
		}
		return texture(imgArg, 0);
	}
	public HBox textureBottom(PGraphics imgArg) {
		if (useTexture == false) {
			initTexture(true, 6, imgArg);
		}
		return texture(imgArg, 5);
	}
	public HBox textureFront(PGraphics imgArg) {
		if (useTexture == false) {
			initTexture(true, 6, imgArg);
		}
		return texture(imgArg, 1);
	}
	public HBox textureBack(PGraphics imgArg) {
		if (useTexture == false) {
			initTexture(true, 6, imgArg);
		}
		return texture(imgArg, 4);
	}
	public HBox textureLeft(PGraphics imgArg) {
		if (useTexture == false) {
			initTexture(true, 6, imgArg);
		}
		return texture(imgArg, 2);
	}
	public HBox textureRight(PGraphics imgArg) {
		if (useTexture == false) {
			initTexture(true, 6, imgArg);
		}
		return texture(imgArg, 3);
	}


	/**************/

	private void initTexture(boolean pg, int sz, Object imgArg) {

		useTexture = true;
		isPgTexture = new boolean[sz];
		txtPG = new PGraphics[sz];
		txt = new PImage[sz];

		if (pg == true) {
			for (int i = 0; i < sz; ++i) {
				texture((PGraphics) imgArg, i);
			}
		} else {
			for (int i = 0; i < sz; ++i) {
				texture(imgArg, i);
			}
		}
	}

	private HBox texture(PGraphics imgArg, int idx) {
		txtPG[idx] = imgArg;
		isPgTexture[idx] = true;
		return this;
	}

	private HBox texture(Object imgArg, int idx) {
		txt[idx] = H.getImage(imgArg);
		isPgTexture[idx] = false;
		return this;
	}

	/*******/


	@Override
	public void drawPrimitive(PGraphics g, boolean usesZ, float drawX, float drawY, float alphaPc) {
		applyStyle(g, alphaPc);
		g.pushMatrix();
			g.translate(drawX, drawY, -anchorZ());
			g.scale(width,height,depth);

			//scale the strokeWeight back down so it appears normal on screen
			float sw = (float) 1.0/width * strokeWeight;
			float w = 1.0f;
			float h = 1.0f;

			// -Z "back" face
			g.beginShape(PConstants.QUADS);
				g.strokeWeight(sw);

				if (useTexture == true) {
					g.tint(fill);
					g.textureMode(PConstants.NORMAL);
					if (isPgTexture[4] == true) {
						g.texture(txtPG[4]);
					} else {
						g.texture(txt[4]);
					}
				}

				g.vertex( 0.5f, -0.5f, -0.5f, 0, 0);
				g.vertex(-0.5f, -0.5f, -0.5f, w, 0);
				g.vertex(-0.5f,  0.5f, -0.5f, w, h);
				g.vertex( 0.5f,  0.5f, -0.5f, 0, h);

			g.endShape(PConstants.CLOSE);


			// +Y "bottom" face
			g.beginShape(PConstants.QUADS);
				g.strokeWeight(sw);

				if (useTexture == true) {
					g.tint(fill);
					g.textureMode(PConstants.NORMAL);
					if (isPgTexture[5] == true) {
						g.texture(txtPG[5]);
					} else {
						g.texture(txt[5]);
					}
				}

				g.vertex(-0.5f,  0.5f,  0.5f, 0, 0);
				g.vertex( 0.5f,  0.5f,  0.5f, w, 0);
				g.vertex( 0.5f,  0.5f, -0.5f, w, h);
				g.vertex(-0.5f,  0.5f, -0.5f, 0, h);

			g.endShape(PConstants.CLOSE);
			

			// +X "right" face
			g.beginShape(PConstants.QUADS);
				g.strokeWeight(sw);

				if (useTexture == true) {
					g.tint(fill);
					g.textureMode(PConstants.NORMAL);
					if (isPgTexture[3] == true) {
						g.texture(txtPG[3]);
					} else {
						g.texture(txt[3]);
					}
				}

				g.vertex( 0.5f, -0.5f,  0.5f, 0, 0);
				g.vertex( 0.5f, -0.5f, -0.5f, w, 0);
				g.vertex( 0.5f,  0.5f, -0.5f, w, h);
				g.vertex( 0.5f,  0.5f,  0.5f, 0, h);

			g.endShape(PConstants.CLOSE);
			

			// -X "left" face
			g.beginShape(PConstants.QUADS);
				g.strokeWeight(sw);

				if (useTexture == true) {
					g.tint(fill);
					g.textureMode(PConstants.NORMAL);
					if (isPgTexture[2] == true) {
						g.texture(txtPG[2]);
					} else {
						g.texture(txt[2]);
					}
				}

				g.vertex(-0.5f, -0.5f, -0.5f, 0, 0);
				g.vertex(-0.5f, -0.5f,  0.5f, w, 0);
				g.vertex(-0.5f,  0.5f,  0.5f, w, h);
				g.vertex(-0.5f,  0.5f, -0.5f, 0, h);

			g.endShape(PConstants.CLOSE);

			// -Y "top" face
			g.beginShape(PConstants.QUADS);
				g.strokeWeight(sw);

				if (useTexture == true) {
					g.tint(fill);
					g.textureMode(PConstants.NORMAL);
					if (isPgTexture[0] == true) {
						g.texture(txtPG[0]);
					} else {
						g.texture(txt[0]);
					}
				}

				g.vertex(-0.5f, -0.5f, -0.5f, 0, 0);
				g.vertex( 0.5f, -0.5f, -0.5f, w, 0);
				g.vertex( 0.5f, -0.5f,  0.5f, w, h);
				g.vertex(-0.5f, -0.5f,  0.5f, 0, h);

			g.endShape(PConstants.CLOSE);


			// +Z "front" face
			g.beginShape(PConstants.QUADS);
				g.strokeWeight(sw);

				if (useTexture == true) {
					g.tint(fill);
					g.textureMode(PConstants.NORMAL);
					if (isPgTexture[1] == true) {
						g.texture(txtPG[1]);
					} else {
						g.texture(txt[1]);
					}
				}

				g.vertex(-0.5f, -0.5f,  0.5f, 0, 0);
				g.vertex( 0.5f, -0.5f,  0.5f, w, 0);
				g.vertex( 0.5f,  0.5f,  0.5f, w, h);
				g.vertex(-0.5f,  0.5f,  0.5f, 0, h);

			g.endShape(PConstants.CLOSE);
			

		g.popMatrix();
	}

	// ---------------------------------------------------------------
	// Generated: the chainable setters, re-declared so they hand back
	// HBox instead of HDrawable3D. A chain keeps its own type, so no cast is
	// needed. Each one only calls the original. Do not edit by hand.
	// ---------------------------------------------------------------

	@Override public HBox loc(float newX, float newY) { super.loc(newX, newY); return this; }
	@Override public HBox loc(float newX, float newY, float newZ) { super.loc(newX, newY, newZ); return this; }
	@Override public HBox loc(processing.core.PVector pt) { super.loc(pt); return this; }
	@Override public HBox x(float newX) { super.x(newX); return this; }
	@Override public HBox y(float newY) { super.y(newY); return this; }
	@Override public HBox z(float newZ) { super.z(newZ); return this; }
	@Override public HBox move(float dx, float dy) { super.move(dx, dy); return this; }
	@Override public HBox move(float dx, float dy, float dz) { super.move(dx, dy, dz); return this; }
	@Override public HBox locAt(int where) { super.locAt(where); return this; }
	@Override public HBox anchor(float pxX, float pxY) { super.anchor(pxX, pxY); return this; }
	@Override public HBox anchor(processing.core.PVector pt) { super.anchor(pt); return this; }
	@Override public HBox anchorX(float pxX) { super.anchorX(pxX); return this; }
	@Override public HBox anchorY(float pxY) { super.anchorY(pxY); return this; }
	@Override public HBox anchorUV(float u, float v) { super.anchorUV(u, v); return this; }
	@Override public HBox anchorU(float u) { super.anchorU(u); return this; }
	@Override public HBox anchorV(float v) { super.anchorV(v); return this; }
	@Override public HBox size(float w, float h) { super.size(w, h); return this; }
	@Override public HBox width(float w) { super.width(w); return this; }
	@Override public HBox height(float h) { super.height(h); return this; }
	@Override public HBox scale(float sw, float sh) { super.scale(sw, sh); return this; }
	@Override public HBox proportional(boolean b) { super.proportional(b); return this; }
	@Override public HBox transformsChildren(boolean b) { super.transformsChildren(b); return this; }
	@Override public HBox fill(int clr) { super.fill(clr); return this; }
	@Override public HBox fill(int clr, int alpha) { super.fill(clr, alpha); return this; }
	@Override public HBox fill(int r, int g, int b) { super.fill(r, g, b); return this; }
	@Override public HBox fill(int r, int g, int b, int a) { super.fill(r, g, b, a); return this; }
	@Override public HBox noFill() { super.noFill(); return this; }
	@Override public HBox stroke(int clr) { super.stroke(clr); return this; }
	@Override public HBox stroke(int clr, int alpha) { super.stroke(clr, alpha); return this; }
	@Override public HBox stroke(int r, int g, int b) { super.stroke(r, g, b); return this; }
	@Override public HBox stroke(int r, int g, int b, int a) { super.stroke(r, g, b, a); return this; }
	@Override public HBox noStroke() { super.noStroke(); return this; }
	@Override public HBox strokeCap(int type) { super.strokeCap(type); return this; }
	@Override public HBox strokeJoin(int type) { super.strokeJoin(type); return this; }
	@Override public HBox strokeWeight(float f) { super.strokeWeight(f); return this; }
	@Override public HBox stylesChildren(boolean b) { super.stylesChildren(b); return this; }
	@Override public HBox rotation(float deg) { super.rotation(deg); return this; }
	@Override public HBox rotationRad(float rad) { super.rotationRad(rad); return this; }
	@Override public HBox rotate(float deg) { super.rotate(deg); return this; }
	@Override public HBox rotateRad(float rad) { super.rotateRad(rad); return this; }
	@Override public HBox rotationX(float deg) { super.rotationX(deg); return this; }
	@Override public HBox rotationXRad(float rad) { super.rotationXRad(rad); return this; }
	@Override public HBox rotateX(float deg) { super.rotateX(deg); return this; }
	@Override public HBox rotateXRad(float rad) { super.rotateXRad(rad); return this; }
	@Override public HBox rotationY(float deg) { super.rotationY(deg); return this; }
	@Override public HBox rotationYRad(float rad) { super.rotationYRad(rad); return this; }
	@Override public HBox rotateY(float deg) { super.rotateY(deg); return this; }
	@Override public HBox rotateYRad(float rad) { super.rotateYRad(rad); return this; }
	@Override public HBox rotationZ(float deg) { super.rotationZ(deg); return this; }
	@Override public HBox rotationZRad(float rad) { super.rotationZRad(rad); return this; }
	@Override public HBox rotateZ(float deg) { super.rotateZ(deg); return this; }
	@Override public HBox rotateZRad(float rad) { super.rotateZRad(rad); return this; }
	@Override public HBox rotatesChildren(boolean b) { super.rotatesChildren(b); return this; }
	@Override public HBox rotationOnAxis(float deg, float x, float y, float z) { super.rotationOnAxis(deg, x, y, z); return this; }
	@Override public HBox rotationOnAxisRad(float rad, float x, float y, float z) { super.rotationOnAxisRad(rad, x, y, z); return this; }
	@Override public HBox alpha(int a) { super.alpha(a); return this; }
	@Override public HBox alphaPc(float f) { super.alphaPc(f); return this; }
	@Override public HBox visibility(boolean v) { super.visibility(v); return this; }
	@Override public HBox show() { super.show(); return this; }
	@Override public HBox hide() { super.hide(); return this; }
	@Override public HBox alphaShift(int da) { super.alphaShift(da); return this; }
	@Override public HBox alphaShiftPc(float f) { super.alphaShiftPc(f); return this; }
	@Override public HBox extras(HBundle b) { super.extras(b); return this; }
	@Override public HBox obj(String key, Object value) { super.obj(key, value); return this; }
	@Override public HBox num(String key, float value) { super.num(key, value); return this; }
	@Override public HBox bool(String key, boolean value) { super.bool(key, value); return this; }
	@Override public HBox size(float s) { super.size(s); return this; }
	@Override public HBox size(processing.core.PVector s) { super.size(s); return this; }
	@Override public HBox size(float w, float h, float d) { super.size(w, h, d); return this; }
	@Override public HBox depth(float f) { super.depth(f); return this; }
	@Override public HBox scale(float s) { super.scale(s); return this; }
	@Override public HBox scale(float sw, float sh, float sd) { super.scale(sw, sh, sd); return this; }
	@Override public HBox anchor(float ancx, float ancy, float ancz) { super.anchor(ancx, ancy, ancz); return this; }
	@Override public HBox anchorAt(int where) { super.anchorAt(where); return this; }
	@Override public HBox anchorZ(float f) { super.anchorZ(f); return this; }
	@Override public HBox anchorW(float f) { super.anchorW(f); return this; }
}
