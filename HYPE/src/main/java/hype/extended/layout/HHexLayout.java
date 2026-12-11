package hype.extended.layout;

import hype.H;
import hype.HDrawable;
import hype.interfaces.HLayout;

import processing.core.PVector;

public class HHexLayout implements HLayout {
	private int currentIndex;
	private float startX, startY, startZ;
	private float spacing;

	// where the walk around the rings has got to
	private int edgeIndex, direction, ring;
	private boolean ringDone;
	private PVector lastPoint;

	// CONSTRUCTORS //

	public HHexLayout() {
		spacing = 16;
	}

	// INDEX //

	/**
	 * Jumps to the given point. The layout walks outwards ring by ring, so
	 * this starts again and steps forward `i` times.
	 */
	@Override
	public HHexLayout currentIndex(int i) {
		resetIndex();
		for (int n = 0; n < i; ++n) step();
		return this;
	}

	@Override
	public int currentIndex() {
		return currentIndex;
	}

	@Override
	public HHexLayout resetIndex() {
		currentIndex = 0;
		edgeIndex = 0;
		direction = 0;
		ring = 0;
		ringDone = false;
		lastPoint = null;
		return this;
	}

	// START LOCATION, THE CENTER OF THE HEXAGON //

	@Override
	public HHexLayout startX(float x) {
		startX = x;
		return this;
	}

	@Override
	public float startX() {
		return startX;
	}

	@Override
	public HHexLayout startY(float y) {
		startY = y;
		return this;
	}

	@Override
	public float startY() {
		return startY;
	}

	@Override
	public HHexLayout startZ(float z) {
		startZ = z;
		return this;
	}

	@Override
	public float startZ() {
		return startZ;
	}

	@Override
	public HHexLayout startLoc(float x, float y) {
		startX = x;
		startY = y;
		startZ = 0;
		return this;
	}

	@Override
	public HHexLayout startLoc(float x, float y, float z) {
		startX = x;
		startY = y;
		startZ = z;
		return this;
	}

	@Override
	public PVector startLoc() {
		return new PVector(startX, startY, startZ);
	}

	/**
	 * Puts the layout in the middle of the stage. This reads the stage size,
	 * so call it after `H.init(this)`.
	 */
	public HHexLayout center() {
		startX = (float) (H.app().width / 2.0);
		startY = (float) (H.app().height / 2.0);
		return this;
	}

	// OLD NAME / still works, same as startX(x)
	public HHexLayout offsetX(float value) {
		return startX(value);
	}

	// OLD NAME / still works, same as startX()
	public float offsetX() {
		return startX();
	}

	// OLD NAME / still works, same as startY(y)
	public HHexLayout offsetY(float value) {
		return startY(value);
	}

	// OLD NAME / still works, same as startY()
	public float offsetY() {
		return startY();
	}

	// HEX SETTINGS //

	public HHexLayout spacing(float size) {
		spacing = size;
		return this;
	}

	public float spacing() {
		return spacing;
	}

	// POINTS //

	@Override
	public PVector getNextPoint() {
		step();

		float x = (float) (spacing * 3.0 / 2.0 * lastPoint.x);
		float y = (float) (spacing * (float) Math.sqrt(3.0) * (lastPoint.y + lastPoint.x / 2.0));

		return new PVector(x + startX, y + startY, startZ);
	}

	@Override
	public boolean hasPoint() {
		return true;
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

	@Override
	public void applyTo(HDrawable target) {
		target.loc(getNextPoint());
	}

	// HELPERS //

	// moves lastPoint on to the next cell / cells are counted in hex steps, not pixels
	private void step() {
		++currentIndex;
		++edgeIndex;

		// the end of this edge of the ring, turn to the next direction
		if (edgeIndex > ring - 1) {
			edgeIndex = 0;
			direction++;
		}

		// the end of this ring, move out to the next one
		if (direction > 5 || ringDone) {
			ringDone = false;
			direction = 0;
			ring++;
			edgeIndex = 0;
			lastPoint = new PVector(0, -ring);
		}

		if (lastPoint == null) {
			// the very first point, the center
			lastPoint = new PVector(0, 0);
			edgeIndex = ring + 1;
			ringDone = true;
			return;
		}

		switch (direction) {
			case 0: lastPoint = new PVector(lastPoint.x + 1, lastPoint.y);     break; // south east
			case 1: lastPoint = new PVector(lastPoint.x,     lastPoint.y + 1); break; // south
			case 2: lastPoint = new PVector(lastPoint.x - 1, lastPoint.y + 1); break; // south west
			case 3: lastPoint = new PVector(lastPoint.x - 1, lastPoint.y);     break; // north west
			case 4: lastPoint = new PVector(lastPoint.x,     lastPoint.y - 1); break; // north
			case 5: lastPoint = new PVector(lastPoint.x + 1, lastPoint.y - 1); break; // north east
		}
	}
}
