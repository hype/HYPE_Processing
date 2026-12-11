/**
 * HRotate
 *
 * Updated by @DonoG on 4/2/16 to enable X,Y and Z rotations
 */

package hype.extended.behavior;

import hype.HBehavior;
import hype.interfaces.HRotatable;
import hype.interfaces.HConstants;
import processing.core.PApplet;

/**
 * A rotation that keeps turning at a steady speed.
 *
 *     r1.run();
 *     d1.rotation( r1.cur() ).draw(this.g);
 *
 * `run()` adds the speed to the rotation it keeps inside, and needs no
 * target. Read it with `cur()` (the z axis), `curX()`, `curY()`, `curZ()`,
 * in degrees, or the `…Rad()` versions in radians. Start it part-way round
 * with `cur(deg)`.
 *
 * The old way still works: give it a `target()` and let `H.drawStage()`
 * run it. That way adds the speed straight onto the target's own rotation
 * and does not move `cur()`.
 */
public class HRotate extends HBehavior {
	private HRotatable target;
	private float speedXRad;
	private float speedYRad;
	private float speedZRad;

	private float curXRotation = 0.0f;
	private float curYRotation = 0.0f;
	private float curZRotation = 0.0f;

	public HRotate() {}

	// the old way: a target and a speed for the z axis
	public HRotate(HRotatable newTarget, float dDeg) {
		target(newTarget);
		speedZRad = dDeg * HConstants.D2R;
	}

	//new constructor to allow x, y and z rotation to be passed
	public HRotate(HRotatable newTarget, float xDeg, float yDeg, float zDeg) {
		target(newTarget);
		speedXRad = xDeg * HConstants.D2R;
		speedYRad = yDeg * HConstants.D2R;
		speedZRad = zDeg * HConstants.D2R;
	}

	//new constructors to allow the behavior to be called with no target
	public HRotate(float xDeg, float yDeg, float zDeg) {
		speedXRad = xDeg * HConstants.D2R;
		speedYRad = yDeg * HConstants.D2R;
		speedZRad = zDeg * HConstants.D2R;
		register();
	}

	public HRotate(float dDeg) {
		speedZRad = dDeg * HConstants.D2R;
		register();
	}

	public HRotate target(HRotatable r) {
		if (r == null) unregister();
		else register();
		target = r;
		return this;
	}

	public HRotatable target() {
		return target;
	}

	// OLD NAME / still works, same as speedZ()
	public HRotate speed(float dDeg) {
		speedZRad = dDeg * HConstants.D2R;
		return this;
	}

	// OLD NAME / still works, same as speedZ()
	public float speed() {
		return speedZRad * HConstants.R2D;
	}

	// OLD NAME / still works, same as speedZRad()
	public HRotate speedRad(float dRad) {
		speedZRad = dRad;
		return this;
	}

	// OLD NAME / still works, same as speedZRad()
	public float speedRad() {
		return speedZRad;
	}

	public HRotate speedX(float dDeg) {
		speedXRad = dDeg * HConstants.D2R;
		return this;
	}

	public float speedX() {
		return speedXRad * HConstants.R2D;
	}

	public HRotate speedXRad(float dRad) {
		speedXRad = dRad;
		return this;
	}

	public float speedXRad() {
		return speedXRad;
	}

	public HRotate speedY(float dDeg) {
		speedYRad = dDeg * HConstants.D2R;
		return this;
	}

	public float speedY() {
		return speedYRad * HConstants.R2D;
	}

	public HRotate speedYRad(float dRad) {
		speedYRad = dRad;
		return this;
	}

	public float speedYRad() {
		return speedYRad;
	}

	public HRotate speedZ(float dDeg) {
		speedZRad = dDeg * HConstants.D2R;
		return this;
	}

	public float speedZ() {
		return speedZRad * HConstants.R2D;
	}

	public HRotate speedZRad(float dRad) {
		speedZRad = dRad;
		return this;
	}

	public float speedZRad() {
		return speedZRad;
	}

	/** Sets the rotation `run()` counts on from, in degrees, on the z axis. Same as `curZ(deg)`. */
	public HRotate cur(float deg) {
		return curZ(deg);
	}

	public HRotate curX(float deg) {
		curXRotation = deg * HConstants.D2R;
		return this;
	}

	public HRotate curY(float deg) {
		curYRotation = deg * HConstants.D2R;
		return this;
	}

	public HRotate curZ(float deg) {
		curZRotation = deg * HConstants.D2R;
		return this;
	}

	/** The rotation for the current frame, in degrees, on the z axis. Same as `curZ()`. */
	public float cur() {
		return curZRotation * HConstants.R2D;
	}
	public float curX() {
		return curXRotation * HConstants.R2D;
	}
	public float curY() {
		return curYRotation * HConstants.R2D;
	}
	public float curZ() {
		return curZRotation * HConstants.R2D;
	}

	public float curRad() {
		return curZRotation;
	}
	public float curXRad() {
		return curXRotation;
	}
	public float curYRad() {
		return curYRotation;
	}
	public float curZRad() {
		return curZRotation;
	}

	/** Adds the speed to the rotation. Call this once a frame, then read it with `cur()`. */
	@Override
	public void run() {
		curXRotation += speedXRad;
		curYRotation += speedYRad;
		curZRotation += speedZRad;
	}

	@Override
	public void runBehavior(PApplet app) {
		if(target==null) return;

		float rotX = target.rotationXRad() + speedXRad;
		float rotY = target.rotationYRad() + speedYRad;
		float rotZ = target.rotationZRad() + speedZRad;
		target.rotationXRad(rotX);
		target.rotationYRad(rotY);
		target.rotationRad(rotZ);
	}

	@Override
	public HRotate register() {
		return (HRotate) super.register();
	}

	@Override
	public HRotate unregister() {
		return (HRotate) super.unregister();
	}
}
