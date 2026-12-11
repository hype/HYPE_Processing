package hype.extended.behavior;

import hype.H;
import hype.HBehavior;
import hype.HDrawable;
import hype.HDrawable3D;
import hype.interfaces.HConstants;
import hype.interfaces.HImageHolder;
import hype.interfaces.HValue;
import hype.HMath;

import processing.core.PApplet;
import processing.core.PImage;

/**
 * Turns how light an image is at one spot into a number.
 *
 *     lightness.run(d.x(), d.y());
 *     d.scale( lightness.cur() );
 *
 * `run(x, y)` reads the pixel at that spot, works out how light it is
 * (0 to 255) and maps that onto `range()`. It needs no target. Read the
 * result with `cur()`. `useLightness()` (the default) takes the middle of
 * the strongest and weakest of red, green and blue; `useBrightness()`
 * takes the strongest.
 *
 * It can be created before `H.init(this)` when given a PImage or nothing.
 * Giving it a file name loads the image, and that needs `H.init(this)` first.
 *
 * The old way still works: give it a `target()` and a `property()` and let
 * `H.drawStage()` run it; the spot is then the target's location.
 */
public class HColorLightness extends HBehavior implements HValue, HImageHolder {

	private HDrawable target;
	private PImage img;
	private int lightOrBright = 1;//lightness == 1, brightness == 2
	private int lastColor = -16777216;//default to black
	private float lightness = 0;

	private float min1, min2, min3;
	private float rel1, rel2, rel3;
	private float max1, max2, max3;
	private float curr1, curr2, curr3;
	private float origw, origh, origd;
	private int property;
	private float lastX, lastY;

	public HColorLightness() {
		property = HConstants.SCALE;
		register();
	}

	public HColorLightness(Object imgArg) {
		this();
		image(imgArg);
	}
	
	@Override
	public HColorLightness image(Object imgArg) {
		img = H.getImage(imgArg);
		return this;
	}

	@Override
	public PImage image() {
		return img;
	}

	public HColorLightness useLightness() {
		lightOrBright = 1;
		return this;
	}

	public HColorLightness useBrightness() {
		lightOrBright = 2;
		return this;
	}

	public boolean usesLightness() {
		return (lightOrBright == 1) ? true : false;
	}

	public boolean usesBrightness() {
		return (lightOrBright == 2) ? true : false;
	}
	
	public HColorLightness target(HDrawable d) {
		target = d;
		if(d != null) {
			origw = d.width();
			origh = d.height();
			origd = 0;
		}
		return this;
	}

	public HColorLightness target(HDrawable3D d) {
		target = d;
		if(d != null) {
			origw = d.width();
			origh = d.height();
			origd = d.depth();
		}
		return this;
	}
	
	public HDrawable target() {
		return target;
	}
		
	public HColorLightness range(float minimum, float maximum) {
		return min(minimum).max(maximum);
	}
	
	public HColorLightness range(
		float minA, float minB,
		float maxA, float maxB
	) {
		return min(minA,minB).max(maxA,maxB);
	}
	
	public HColorLightness range(
		float minA, float minB, float minC,
		float maxA, float maxB, float maxC
	) {
		return min(minA,minB,minC).max(maxA,maxB,maxC);
	}
	
	public HColorLightness min(float a) {
		return min(a,a);
	}
	
	public HColorLightness min(float a, float b) {
		return min(a,b,0);
	}
	
	public HColorLightness min(float a, float b, float c) {
		min1 = a;
		min2 = b;
		min3 = c;
		return this;
	}
	
	public float min() {
		return min1;
	}
	
	public float min1() {
		return min1;
	}
	
	public float min2() {
		return min2;
	}
	
	public float min3() {
		return min3;
	}
	
	public HColorLightness relativeVal(float a) {
		return relativeVal(a,a);
	}
	
	public HColorLightness relativeVal(float a, float b) {
		return relativeVal(a,b,0);
	}
	
	public HColorLightness relativeVal(float a, float b, float c) {
		rel1 = a;
		rel2 = b;
		rel3 = c;
		return this;
	}
	
	public float relativeVal() {
		return rel1;
	}
	
	public float relativeVal1() {
		return rel1;
	}
	
	public float relativeVal2() {
		return rel2;
	}
	
	public float relativeVal3() {
		return rel3;
	}
	
	public HColorLightness max(float a) {
		return max(a,a);
	}
	
	public HColorLightness max(float a, float b) {
		return max(a,b,0);
	}
	
	public HColorLightness max(float a, float b, float c) {
		max1 = a;
		max2 = b;
		max3 = c;
		return this;
	}
	
	public float max() {
		return max1;
	}
	
	public float max1() {
		return max1;
	}
	
	public float max2() {
		return max2;
	}
	
	public float max3() {
		return max3;
	}
	
	public HColorLightness property(int id) {
		property = id;
		return this;
	}
	
	public int property() {
		return property;
	}

	private int getColor(float x, float y) {
		return (img == null) ? 0 : img.get(Math.round(x), Math.round(y));
	}

	private float getLightness(int c) {

		float r = (c >> 16 & 0xff);
		float g = (c >> 8 & 0xff);
		float b = (c & 0xff);

		float min = Math.min(r, g);
		min = Math.min(min, b);

		float max = Math.max(r, g);
		max = Math.max(max, b);

		return ( max + min ) / 2;
	}

	private float getBrightness(int c) {

		float r = (c >> 16 & 0xff);
		float g = (c >> 8 & 0xff);
		float b = (c & 0xff);

		float max = Math.max(r, g);
		max = Math.max(max, b);

		return max;
	}
	
	// OLD NAME / still works, same as run() / returns the lightness, 0 to 255
	public float nextRaw() {
		run();
		return lightness;
	}

	/**
	 * Reads the image at the target's location; with no target, at the
	 * spot last given to `run(x, y)`.
	 */
	@Override
	public void run() {
		if(target != null) run(target.x(), target.y());
		else run(lastX, lastY);
	}

	/**
	 * Reads the image at `x`, `y` and works out the values. Call this once
	 * a frame for each object, then read the result with `cur()`.
	 */
	public void run(float x, float y) {
		lastX = x;
		lastY = y;

		int c = getColor(x, y);

		if (c != lastColor) {
			lastColor = c;

			if (usesLightness()) {
				lightness = getLightness(c);
			} else {
				lightness = getBrightness(c);
			}
		}
		
		curr1 = HMath.map(lightness, 0,255, min1,max1) + rel1;
		curr2 = HMath.map(lightness, 0,255, min2,max2) + rel2;
		curr3 = HMath.map(lightness, 0,255, min3,max3) + rel3;
	}

	/** How light the image was at the last spot read, 0 to 255. */
	public float lightness() {
		return lightness;
	}

	/** The value for the last spot read: the lightness mapped onto `range()`, plus `relativeVal()`. */
	@Override
	public float cur()  { return curr1; }
	@Override
	public float cur1() { return curr1; }
	@Override
	public float cur2() { return curr2; }
	@Override
	public float cur3() { return curr3; }

	// OLD NAMES / still work, same as cur(), cur1(), cur2(), cur3()
	public float curr() {
		return curr1;
	}
	
	public float curr1() {
		return curr1;
	}
	
	public float curr2() {
		return curr2;
	}
	
	public float curr3() {
		return curr3;
	}
	
	@Override
	public void runBehavior(PApplet app) {
		if(target == null) return;
		
		run();
		writeProperty(target, property, curr1, curr2, curr3, origw, origh, origd);
	}
	
	@Override
	public HColorLightness register() {
		return (HColorLightness) super.register();
	}
	
	@Override
	public HColorLightness unregister() {
		return (HColorLightness) super.unregister();
	}
}
