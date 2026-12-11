package hype.extended.layout;

import hype.H;
import hype.HDrawable;
import hype.interfaces.HLayout;

import processing.core.PVector;

public class HShapeLayout implements HLayout {
	private int currentIndex;
	private float startX, startY, startZ;
	private HDrawable shape;
	private float[] bounds;
	private int iterationLimit;
	private boolean hasPoint;

	// CONSTRUCTORS //

	public HShapeLayout() {
		iterationLimit = 1024;
		bounds = new float[4];
	}

	// INDEX //

	/**
	 * Sets the point counter. The points are random, so this does not bring
	 * back an earlier point.
	 */
	@Override
	public HShapeLayout currentIndex(int i) {
		currentIndex = i;
		return this;
	}

	@Override
	public int currentIndex() {
		return currentIndex;
	}

	@Override
	public HShapeLayout resetIndex() {
		currentIndex = 0;
		hasPoint = false;
		return this;
	}

	// START LOCATION, A SHIFT ADDED TO EVERY POINT //

	@Override
	public HShapeLayout startX(float x) {
		startX = x;
		return this;
	}

	@Override
	public float startX() {
		return startX;
	}

	@Override
	public HShapeLayout startY(float y) {
		startY = y;
		return this;
	}

	@Override
	public float startY() {
		return startY;
	}

	@Override
	public HShapeLayout startZ(float z) {
		startZ = z;
		return this;
	}

	@Override
	public float startZ() {
		return startZ;
	}

	@Override
	public HShapeLayout startLoc(float x, float y) {
		startX = x;
		startY = y;
		startZ = 0;
		return this;
	}

	@Override
	public HShapeLayout startLoc(float x, float y, float z) {
		startX = x;
		startY = y;
		startZ = z;
		return this;
	}

	@Override
	public PVector startLoc() {
		return new PVector(startX, startY, startZ);
	}

	// SHAPE SETTINGS //

	/**
	 * Sets the drawable whose shape the points have to land inside.
	 *
	 * The area searched is measured here, once. If you move, resize or rotate
	 * the shape afterwards, call `refresh()`.
	 */
	public HShapeLayout target(HDrawable d) {
		shape = d;
		return refresh();
	}

	public HDrawable target() {
		return shape;
	}

	/**
	 * Measures the shape again. Call this after moving, resizing or rotating
	 * the shape given to `target()`.
	 */
	public HShapeLayout refresh() {
		if (shape != null) shape.bounds(bounds);
		return this;
	}

	/**
	 * Sets how many random spots are tried before giving up on a point.
	 * The default is 1024.
	 */
	public HShapeLayout iterationLimit(int i) {
		iterationLimit = i;
		return this;
	}

	public int iterationLimit() {
		return iterationLimit;
	}

	/** Returns true when the given spot is inside the shape. */
	public boolean contains(float x, float y) {
		if (shape == null) return false;
		return shape.contains(x, y);
	}

	// POINTS //

	/**
	 * Returns a random point inside the shape, shifted by the start location.
	 *
	 * When no shape is set, or no spot was found within `iterationLimit`
	 * tries, this returns the start location and `hasPoint()` is false.
	 * This needs the running sketch, so only ask for points after
	 * `H.init(this)`.
	 */
	@Override
	public PVector getNextPoint() {
		++currentIndex;
		hasPoint = false;

		if (shape != null) {
			float x1 = bounds[0];
			float y1 = bounds[1];
			float x2 = bounds[0] + bounds[2];
			float y2 = bounds[1] + bounds[3];

			for (int i = 0; i < iterationLimit; ++i) {
				float x = H.app().random(x1, x2);
				float y = H.app().random(y1, y2);
				if (shape.contains(x, y)) {
					hasPoint = true;
					return new PVector(x + startX, y + startY, startZ);
				}
			}
		}

		return new PVector(startX, startY, startZ);
	}

	@Override
	public boolean hasPoint() {
		return hasPoint;
	}

	// EXTRAS //

	@Override
	public float getRotation() {
		return 0;
	}

	@Override
	public float getRotationX() {
		return 0;
	}

	@Override
	public float getRotationY() {
		return 0;
	}

	@Override
	public float getScale() {
		return 1;
	}

	@Override
	public float getSize() {
		return 0;
	}

	// POOL PATTERN //

	/**
	 * Places the drawable on the next point. When there is no point, the
	 * drawable is left where it was.
	 */
	@Override
	public void applyTo(HDrawable target) {
		PVector pt = getNextPoint();
		if (hasPoint) target.loc(pt);
	}
}
