package hype.extended.layout;

import hype.H;
import hype.HDrawable;
import hype.interfaces.HLayout;

import processing.core.PVector;

import java.util.ArrayList;

public class HPackingLayout implements HLayout {
	private int currentIndex;
	private float startX, startY, startZ;
	private float areaW, areaH;

	private int numItems, numTries;
	private float maxSizeInit, maxSize, minSize;

	// the packed circles / x and y are the center, z is the diameter
	private ArrayList<PVector> pos;
	private boolean firstRun;
	private int count;
	private int volume;

	private boolean hasPoint;
	private float lastSize;

	// CONSTRUCTORS //

	public HPackingLayout() {
		pos = new ArrayList<PVector>();
		firstRun = true;

		numItems = 100;
		numTries = 200;

		maxSizeInit = 450.0f;
		maxSize = 450.0f;
		minSize = 3.0f;
	}

	// INDEX //

	@Override
	public HPackingLayout currentIndex(int i) {
		currentIndex = i;
		return this;
	}

	@Override
	public int currentIndex() {
		return currentIndex;
	}

	/**
	 * Goes back to the first circle. The same circles are handed out again;
	 * use `reset()` to pack a new set.
	 */
	@Override
	public HPackingLayout resetIndex() {
		currentIndex = 0;
		return this;
	}

	/**
	 * Throws the packed circles away, packs a new set and goes back to the
	 * first one.
	 */
	public HPackingLayout reset() {
		resetIndex();
		pos.clear();
		maxSize = maxSizeInit;
		generatePoints();
		return this;
	}

	// START LOCATION, THE TOP LEFT CORNER OF THE AREA TO FILL //

	@Override
	public HPackingLayout startX(float x) {
		startX = x;
		return this;
	}

	@Override
	public float startX() {
		return startX;
	}

	@Override
	public HPackingLayout startY(float y) {
		startY = y;
		return this;
	}

	@Override
	public float startY() {
		return startY;
	}

	@Override
	public HPackingLayout startZ(float z) {
		startZ = z;
		return this;
	}

	@Override
	public float startZ() {
		return startZ;
	}

	@Override
	public HPackingLayout startLoc(float x, float y) {
		startX = x;
		startY = y;
		startZ = 0;
		return this;
	}

	@Override
	public HPackingLayout startLoc(float x, float y, float z) {
		startX = x;
		startY = y;
		startZ = z;
		return this;
	}

	@Override
	public PVector startLoc() {
		return new PVector(startX, startY, startZ);
	}

	// PACKING SETTINGS //

	/**
	 * Sets the width and height of the area to fill. Left unset, the area is
	 * the whole stage.
	 */
	public HPackingLayout size(float w, float h) {
		areaW = w;
		areaH = h;
		return this;
	}

	/** Returns the area to fill; 0, 0 means the whole stage. */
	public PVector size() {
		return new PVector(areaW, areaH);
	}

	/**
	 * Sets how many circles to pack. Match this to the number of objects in
	 * the sketch. The default is 100.
	 */
	public HPackingLayout numItems(int i) {
		numItems = i;
		return this;
	}

	public int numItems() {
		return numItems;
	}

	/**
	 * Sets how many random spots are tried for each circle before the circle
	 * size is reduced. The default is 200.
	 */
	public HPackingLayout numTries(int i) {
		numTries = i;
		return this;
	}

	public int numTries() {
		return numTries;
	}

	// OLD NAME / still works, same as numTries(i)
	public HPackingLayout numTrys(int i) {
		return numTries(i);
	}

	// OLD NAME / still works, same as numTries()
	public int numTrys() {
		return numTries();
	}

	/** Sets the diameter of the largest circle. The default is 450. */
	public HPackingLayout maxSize(float f) {
		maxSizeInit = f;
		maxSize = f;
		return this;
	}

	public float maxSize() {
		return maxSizeInit;
	}

	/** Returns the diameter the packing has shrunk to so far. */
	public float curMaxSize() {
		return maxSize;
	}

	/** Sets the diameter of the smallest circle. The default is 3. */
	public HPackingLayout minSize(float f) {
		minSize = f;
		return this;
	}

	public float minSize() {
		return minSize;
	}

	// POINTS //

	/**
	 * Returns the center of the next circle. Read its diameter with
	 * `getSize()`.
	 *
	 * Once every packed circle has been handed out this returns the start
	 * location and `hasPoint()` is false. The circles are packed the first
	 * time this is called, which needs the running sketch, so only ask for
	 * points after `H.init(this)`.
	 */
	@Override
	public PVector getNextPoint() {
		if (firstRun) generatePoints();

		float x = 0.0f;
		float y = 0.0f;
		lastSize = 0.0f;
		hasPoint = false;

		if (currentIndex >= 0 && currentIndex < pos.size()) {
			PVector p = pos.get(currentIndex);
			x = p.x;
			y = p.y;
			lastSize = p.z;
			hasPoint = true;
		}

		++currentIndex;
		return new PVector(x + startX, y + startY, startZ);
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

	/**
	 * Returns the diameter of the circle just returned, or 0 when there was
	 * no circle left.
	 */
	@Override
	public float getSize() {
		return lastSize;
	}

	// POOL PATTERN //

	/**
	 * Centers the drawable on the next circle and sizes it to fit. When no
	 * circle is left the drawable is hidden.
	 */
	@Override
	public void applyTo(HDrawable target) {
		PVector p = getNextPoint();

		if (lastSize == 0.0f) {
			target.hide();
		} else {
			target.anchorAt(H.CENTER);
			target.loc(p.x, p.y);
			if (startZ != 0) target.z(startZ);
			target.size(lastSize);
		}
	}

	// HELPERS //

	private float areaWidth() {
		return (areaW > 0) ? areaW : H.app().width;
	}

	private float areaHeight() {
		return (areaH > 0) ? areaH : H.app().height;
	}

	private void generatePoints() {
		count = 0;
		volume = (int) (areaWidth() * areaHeight());

		for (int i = 0; i < numItems; ++i) {
			runPacking();
		}
		firstRun = false;
	}

	private void runPacking() {
		int start = count;
		float w = areaWidth();
		float h = areaHeight();

		for (int i = 0; i < numTries; ++i) {
			if (count >= numItems || maxSize < minSize) {
				break;
			}

			float xPos = H.app().random(0, w);
			float yPos = H.app().random(0, h);

			float r = maxSize / 2.0f;
			float v = (float) Math.PI * (r * r) * 0.8f;

			if (!collides(xPos, yPos, r)) {
				pos.add(new PVector(xPos, yPos, maxSize));

				volume -= v;
				if (volume / v < 20) {
					maxSize = maxSize * 0.95f;
				}
				++count;
			}
		}
		if (start == count) maxSize = maxSize * 0.95f;
	}

	private boolean collides(float x, float y, float r) {
		for (PVector p : pos) {
			float a = p.z / 2 + r;
			float dx = p.x - x;
			float dy = p.y - y;
			if (a * a > (dx * dx + dy * dy)) return true;
		}
		return false;
	}
}
