package hype.extended.colorist;

import hype.H;
import hype.HDrawable;
import hype.HMath;
import hype.HWarnings;
import hype.interfaces.HColorist;

import java.util.ArrayList;

public class HColorPool implements HColorist {
	private ArrayList<Integer> colorList;
	private boolean fillFlag, strokeFlag;
	private boolean warned;

	// CONSTRUCTORS //

	public HColorPool(int... colors) {
		colorList = new ArrayList<Integer>();
		for(int i=0; i<colors.length; ++i) add(colors[i]);

		fillAndStroke();
	}

	// WHAT TO COLOR //

	@Override
	public HColorPool fillOnly() {
		fillFlag = true;
		strokeFlag = false;
		return this;
	}

	@Override
	public HColorPool strokeOnly() {
		fillFlag = false;
		strokeFlag = true;
		return this;
	}

	@Override
	public HColorPool fillAndStroke() {
		fillFlag = strokeFlag = true;
		return this;
	}

	@Override
	public boolean appliesFill() {
		return fillFlag;
	}

	@Override
	public boolean appliesStroke() {
		return strokeFlag;
	}

	// POOL SETTINGS //

	public HColorPool add(int clr) {
		colorList.add(clr);
		return this;
	}

	/**
	 * Adds the color `freq` times, so it is picked that much more often.
	 */
	public HColorPool add(int clr, int freq) {
		while(freq-- > 0) colorList.add(clr);
		return this;
	}

	/** Empties the pool. */
	public HColorPool clear() {
		colorList.clear();
		return this;
	}

	/** Returns how many colors are in the pool, counting repeats. */
	public int size() {
		return colorList.size();
	}

	/** Returns a copy of every color in the pool, in the order added. */
	public int[] colors() {
		int[] arr = new int[colorList.size()];
		for(int i=0; i<arr.length; ++i) arr[i] = colorList.get(i);
		return arr;
	}

	// COLORS //

	/**
	 * Returns a random color from the pool. This needs the running sketch,
	 * so only ask for colors after `H.init(this)`.
	 *
	 * An empty pool returns 0, which is fully transparent.
	 */
	public int getColor() {
		if(colorList.size() <= 0) {
			warnEmpty();
			return 0;
		}

		int index = (int) Math.floor(H.app().random(colorList.size()));
		return colorList.get(index);
	}

	/**
	 * Returns a color picked with the given seed. The same seed always picks
	 * the same color.
	 */
	public int getColor(int seed) {
		HMath.tempSeed(seed);
		int clr = getColor();
		HMath.removeTempSeed();
		return clr;
	}

	/**
	 * Returns the color at the given place in the pool, counting from 0.
	 * An index past either end wraps around, so `getColorAt(i)` in a loop
	 * keeps cycling through the colors.
	 */
	public int getColorAt(int index) {
		int n = colorList.size();
		if(n <= 0) {
			warnEmpty();
			return 0;
		}
		return colorList.get( ((index % n) + n) % n );
	}

	/** Returns a random color from the pool; the arguments are not used. */
	@Override
	public int getColor(float x, float y, int baseColor) {
		return getColor();
	}

	// APPLY //

	/**
	 * Gives the drawable a random color from the pool. When this colorist
	 * applies both fill and stroke, each gets its own random pick.
	 */
	@Override
	public HDrawable applyColor(HDrawable drawable) {
		if(fillFlag)
			drawable.fill(getColor());
		if(strokeFlag)
			drawable.stroke(getColor());
		return drawable;
	}

	// COPY //

	@Override
	public HColorPool createCopy() {
		HColorPool copy = new HColorPool();
		copy.fillFlag = fillFlag;
		copy.strokeFlag = strokeFlag;

		for(int i=0; i< colorList.size(); ++i) {
			int clr = colorList.get(i);
			copy.colorList.add( clr );
		}
		return copy;
	}

	// HELPERS //

	private void warnEmpty() {
		if(warned || H.app() == null) return;
		warned = true;
		HWarnings.warn("Empty Color Pool", "HColorPool.getColor()",
			"This pool has no colors, so it returns a fully transparent color. Add colors with add() or in the constructor.");
	}
}
