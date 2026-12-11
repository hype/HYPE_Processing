package hype.interfaces;

import hype.HDrawable;
import processing.core.PVector;

/**
 * The blueprint every layout follows.
 *
 * A layout hands out one point at a time. A sketch asks for the next point
 * with `getNextPoint()` and places an object there itself:
 *
 *     PVector pt = layout.getNextPoint();
 *     d.rotation( layout.getRotation() ).loc(pt.x, pt.y);
 *
 * The getters `hasPoint()`, `getRotation()`, `getRotationX()`,
 * `getRotationY()`, `getScale()` and `getSize()` always describe the point
 * that `getNextPoint()` returned last.
 *
 * Writing a new layout: implement every method below, return your own class
 * from the chainable setters, never touch `H.app()` in a constructor, and
 * keep the file in this order: fields, constructors, index, start location,
 * your own settings, points, extras, `applyTo()`, private helpers.
 */
public interface HLayout {

	// INDEX //

	/**
	 * Jumps to the given point. The next call to `getNextPoint()` returns
	 * point number `i`, counting from 0.
	 *
	 * @chainable
	 */
	public HLayout currentIndex(int i);

	/** Returns how many points have been handed out so far. */
	public int currentIndex();

	/**
	 * Starts the layout again from its first point.
	 *
	 * @chainable
	 */
	public HLayout resetIndex();

	// START LOCATION //

	/**
	 * Sets where the layout sits on the x axis. For a grid this is the first
	 * cell; for circular layouts it is the center.
	 *
	 * @chainable
	 */
	public HLayout startX(float x);

	public float startX();

	/** @chainable */
	public HLayout startY(float y);

	public float startY();

	/** @chainable */
	public HLayout startZ(float z);

	public float startZ();

	/**
	 * Sets x and y together. This also sets z back to 0.
	 *
	 * @chainable
	 */
	public HLayout startLoc(float x, float y);

	/** @chainable */
	public HLayout startLoc(float x, float y, float z);

	/** Returns a copy of the start location. */
	public PVector startLoc();

	// POINTS //

	/**
	 * Returns the next point and moves the layout on by one. Never returns
	 * null; check `hasPoint()` when a layout can run out of points.
	 */
	public PVector getNextPoint();

	/**
	 * Returns false when the layout had no real point to give the last time
	 * `getNextPoint()` was called.
	 */
	public boolean hasPoint();

	// EXTRAS, ABOUT THE POINT JUST RETURNED //

	/** Rotation around the z axis in degrees, or 0 when the layout has none. */
	public float getRotation();

	/** Rotation around the x axis in degrees, or 0 when the layout has none. */
	public float getRotationX();

	/** Rotation around the y axis in degrees, or 0 when the layout has none. */
	public float getRotationY();

	/** Scale factor, or 1 when the layout has none. */
	public float getScale();

	/** Size in pixels, or 0 when the layout does not provide one. */
	public float getSize();

	// POOL PATTERN //

	/**
	 * Places the given drawable on the next point. Used by HDrawablePool.
	 * Sketches that draw their own objects use `getNextPoint()` instead.
	 */
	public void applyTo(HDrawable target);
}
