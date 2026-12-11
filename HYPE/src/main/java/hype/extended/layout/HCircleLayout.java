package hype.extended.layout;

import hype.H;
import hype.HDrawable;
import hype.interfaces.HLayout;

import processing.core.PVector;

import static processing.core.PApplet.cos;
import static processing.core.PApplet.map;
import static processing.core.PApplet.radians;
import static processing.core.PApplet.sin;

public class HCircleLayout implements HLayout {
	private int currentIndex;
	private float startX, startY, startZ;
	private float radius;
	private float angleStep, angleStepRad;
	private float startAngle, startAngleRad;
	private boolean rotateTarget;
	private boolean useNoise;
	private float noiseAmount, noiseStep;

	// CONSTRUCTORS //

	public HCircleLayout() {
		radius = 100;
		noiseAmount = 150;
		noiseStep = 0.1f;
		angleStep(60);
		startAngle(0);
	}

	// INDEX //

	@Override
	public HCircleLayout currentIndex(int i) {
		currentIndex = i;
		return this;
	}

	@Override
	public int currentIndex() {
		return currentIndex;
	}

	@Override
	public HCircleLayout resetIndex() {
		currentIndex = 0;
		return this;
	}

	// START LOCATION, THE CENTER OF THE CIRCLE //

	@Override
	public HCircleLayout startX(float x) {
		startX = x;
		return this;
	}

	@Override
	public float startX() {
		return startX;
	}

	@Override
	public HCircleLayout startY(float y) {
		startY = y;
		return this;
	}

	@Override
	public float startY() {
		return startY;
	}

	@Override
	public HCircleLayout startZ(float z) {
		startZ = z;
		return this;
	}

	@Override
	public float startZ() {
		return startZ;
	}

	@Override
	public HCircleLayout startLoc(float x, float y) {
		startX = x;
		startY = y;
		startZ = 0;
		return this;
	}

	@Override
	public HCircleLayout startLoc(float x, float y, float z) {
		startX = x;
		startY = y;
		startZ = z;
		return this;
	}

	@Override
	public PVector startLoc() {
		return new PVector(startX, startY, startZ);
	}

	// CIRCLE SETTINGS //

	public HCircleLayout radius(float f) {
		radius = f;
		return this;
	}

	public float radius() {
		return radius;
	}

	/**
	 * Sets the angle between one point and the next, in degrees.
	 * The default is 60.
	 */
	public HCircleLayout angleStep(float deg) {
		angleStep = deg;
		angleStepRad = radians(deg);
		return this;
	}

	public float angleStep() {
		return angleStep;
	}

	public float angleStepRad() {
		return angleStepRad;
	}

	/**
	 * Sets the angle of the first point, in degrees. 0 is to the right of the
	 * center, -90 is above it.
	 */
	public HCircleLayout startAngle(float deg) {
		startAngle = deg;
		startAngleRad = radians(deg);
		return this;
	}

	public float startAngle() {
		return startAngle;
	}

	public float startAngleRad() {
		return startAngleRad;
	}

	/**
	 * When true, `applyTo()` also rotates each drawable to follow the circle.
	 * Sketches that place their own objects read `getRotation()` instead.
	 */
	public HCircleLayout rotateTarget(boolean b) {
		rotateTarget = b;
		return this;
	}

	public boolean rotateTarget() {
		return rotateTarget;
	}

	/**
	 * When true, each point is pushed in or out from the radius by perlin
	 * noise. This needs the running sketch, so only ask for points after
	 * `H.init(this)`.
	 */
	public HCircleLayout useNoise(boolean b) {
		useNoise = b;
		return this;
	}

	public boolean useNoise() {
		return useNoise;
	}

	/**
	 * Sets how far, in pixels, noise can push a point in or out.
	 * The default is 150.
	 */
	public HCircleLayout noiseAmount(float f) {
		noiseAmount = f;
		return this;
	}

	public float noiseAmount() {
		return noiseAmount;
	}

	/**
	 * Sets how far the noise moves on from one point to the next. Small
	 * values give a smooth outline, large values a jagged one.
	 * The default is 0.1.
	 */
	public HCircleLayout noiseStep(float f) {
		noiseStep = f;
		return this;
	}

	public float noiseStep() {
		return noiseStep;
	}

	// POINTS //

	@Override
	public PVector getNextPoint() {
		float a = startAngleRad + (angleStepRad * currentIndex);

		float r = radius;
		if (useNoise) {
			float n = H.app().noise(noiseStep * currentIndex);
			n = map(n, 0.0f, 1.0f, -1.0f, 1.0f);
			r = radius + noiseAmount * n;
		}

		float x = r * cos(a) + startX;
		float y = r * sin(a) + startY;
		float z = startZ;

		++currentIndex;
		return new PVector(x, y, z);
	}

	@Override
	public boolean hasPoint() {
		return true;
	}

	// EXTRAS //

	/**
	 * Returns the rotation, in degrees, for the point just returned:
	 * 90 plus one `angleStep` for every point before it.
	 *
	 * `startAngle()` moves the points around the circle but is NOT added to
	 * this rotation. Existing sketches rely on that, so it stays.
	 */
	@Override
	public float getRotation() {
		return getRotation(lastIndex());
	}

	/** Returns the rotation, in degrees, for point number `step`. */
	public float getRotation(int step) {
		return 90.0f + (angleStep * step);
	}

	public float getRotationRad() {
		return getRotationRad(lastIndex());
	}

	public float getRotationRad(int step) {
		return radians(90) + (angleStepRad * step);
	}

	// OLD NAME / still works, same as getRotationRad()
	public float getRotationRadians() {
		return getRotationRad();
	}

	// OLD NAME / still works, same as getRotationRad(step)
	public float getRotationRadians(int step) {
		return getRotationRad(step);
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
		if (rotateTarget) target.rotationZRad(getRotationRad());
	}

	// HELPERS //

	// the index of the point that getNextPoint() returned last
	private int lastIndex() {
		return (currentIndex > 0) ? currentIndex - 1 : 0;
	}
}
