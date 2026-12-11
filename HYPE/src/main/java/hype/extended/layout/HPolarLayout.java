package hype.extended.layout;

import hype.HDrawable;
import hype.HMath;
import hype.interfaces.HConstants;
import hype.interfaces.HLayout;

import processing.core.PVector;

import static processing.core.PApplet.cos;
import static processing.core.PApplet.sin;

public class HPolarLayout implements HLayout {
	private int currentIndex;
	private float startX, startY, startZ;
	private float length, angleStep;
	private boolean scaleByDistance;
	private float scaleMultiplier;
	private float lastScale;

	// CONSTRUCTORS //

	public HPolarLayout() {
		length = 1;
		angleStep = 0.1f;
		lastScale = 1;
	}

	/**
	 * @param length    How far each point moves out from the one before.
	 * @param angleStep The angle between one point and the next, in RADIANS.
	 */
	public HPolarLayout(float length, float angleStep) {
		this();
		this.length = length;
		this.angleStep = angleStep;
	}

	// INDEX //

	@Override
	public HPolarLayout currentIndex(int i) {
		currentIndex = i;
		return this;
	}

	@Override
	public int currentIndex() {
		return currentIndex;
	}

	@Override
	public HPolarLayout resetIndex() {
		currentIndex = 0;
		return this;
	}

	// START LOCATION, THE CENTER OF THE SPIRAL //

	@Override
	public HPolarLayout startX(float x) {
		startX = x;
		return this;
	}

	@Override
	public float startX() {
		return startX;
	}

	@Override
	public HPolarLayout startY(float y) {
		startY = y;
		return this;
	}

	@Override
	public float startY() {
		return startY;
	}

	@Override
	public HPolarLayout startZ(float z) {
		startZ = z;
		return this;
	}

	@Override
	public float startZ() {
		return startZ;
	}

	@Override
	public HPolarLayout startLoc(float x, float y) {
		startX = x;
		startY = y;
		startZ = 0;
		return this;
	}

	@Override
	public HPolarLayout startLoc(float x, float y, float z) {
		startX = x;
		startY = y;
		startZ = z;
		return this;
	}

	@Override
	public PVector startLoc() {
		return new PVector(startX, startY, startZ);
	}

	// OLD NAME / still works, same as startX() and startY() together / z is left alone
	public HPolarLayout offset(float x, float y) {
		startX = x;
		startY = y;
		return this;
	}

	// OLD NAME / still works, same as startX(x)
	public HPolarLayout offsetX(float f) {
		return startX(f);
	}

	// OLD NAME / still works, same as startX()
	public float offsetX() {
		return startX();
	}

	// OLD NAME / still works, same as startY(y)
	public HPolarLayout offsetY(float f) {
		return startY(f);
	}

	// OLD NAME / still works, same as startY()
	public float offsetY() {
		return startY();
	}

	// SPIRAL SETTINGS //

	/**
	 * Sets how far each point moves out from the one before. The first point
	 * always sits exactly on the start location.
	 */
	public HPolarLayout length(float f) {
		length = f;
		return this;
	}

	public float length() {
		return length;
	}

	/**
	 * Sets the angle between one point and the next, in RADIANS.
	 * Use `angleStepDeg()` to work in degrees.
	 */
	public HPolarLayout angleStep(float rad) {
		angleStep = rad;
		return this;
	}

	/** Returns the angle between one point and the next, in RADIANS. */
	public float angleStep() {
		return angleStep;
	}

	/** Sets the angle between one point and the next, in degrees. */
	public HPolarLayout angleStepDeg(float deg) {
		angleStep = deg * HConstants.D2R;
		return this;
	}

	/** Returns the angle between one point and the next, in degrees. */
	public float angleStepDeg() {
		return angleStep * HConstants.R2D;
	}

	/**
	 * Turns on scaling by distance: the further a point is from the start
	 * location, the bigger its scale. The scale for a point is its distance
	 * in pixels multiplied by `f`.
	 */
	public HPolarLayout scale(float f) {
		scaleByDistance = true;
		scaleMultiplier = f;
		return this;
	}

	/** Returns the multiplier set with `scale(f)`. */
	public float scale() {
		return scaleMultiplier;
	}

	/** Turns scaling by distance off again. */
	public HPolarLayout noScale() {
		scaleByDistance = false;
		return this;
	}

	// POINTS //

	@Override
	public PVector getNextPoint() {
		PVector pt = new PVector();

		float r     = currentIndex * length;
		float theta = currentIndex * angleStep;

		pt.x = r * cos(theta) + startX;
		pt.y = r * sin(theta) + startY;
		pt.z = startZ;

		lastScale = scaleByDistance
			? HMath.dist(startX, startY, pt.x, pt.y) * scaleMultiplier
			: 1;

		++currentIndex;

		return pt;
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

	/**
	 * Returns the scale for the point just returned, or 1 when `scale(f)`
	 * has not been called.
	 */
	@Override
	public float getScale() {
		return lastScale;
	}

	@Override
	public float getSize() {
		return 0;
	}

	// POOL PATTERN //

	@Override
	public void applyTo(HDrawable target) {
		target.loc(getNextPoint());
		if (scaleByDistance) target.scale(lastScale);
	}
}
