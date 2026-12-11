package hype.extended.behavior;

import hype.HBehavior;
import hype.interfaces.HConstants;
import hype.interfaces.HLocatable;
import hype.interfaces.HPosition;
import processing.core.PApplet;

/**
 * A point that moves at a speed, and can speed up or slow down.
 *
 *     velocity.run();
 *     d1.loc( velocity.x(), velocity.y() ).draw(this.g);
 *
 * `run()` adds the velocity to the point, then adds the acceleration to
 * the velocity. It needs no target. Say where the point starts with
 * `loc(x, y)` and read where it is with `x()` and `y()`.
 *
 * Given a `target()`, it moves that object instead of its own point, and
 * `x()`, `y()` report where the object is. That is also the old way:
 * `H.drawStage()` then runs it.
 */
public class HVelocity extends HBehavior implements HPosition {
	private float velocityX, velocityY, accelX, accelY;
	private float x, y;          // its own point, used while there is no target
	private HLocatable target;

	// SETTINGS //

	/** Gives it an object to move, and registers it for the old way. */
	public HVelocity target(HLocatable t) {
		if(t == null) unregister();
		else register();
		target = t;
		return this;
	}

	public HLocatable target() {
		return target;
	}

	/** Sets where the point starts. Not needed when there is a target. */
	public HVelocity loc(float x, float y) {
		this.x = x;
		this.y = y;
		return this;
	}

	/** Sets the speed, in pixels a frame, and the direction, in degrees. */
	public HVelocity velocity(float velocity, float deg) {
		return velocityRad(velocity, deg*HConstants.D2R);
	}

	public HVelocity velocityRad(float velocity, float rad) {
		velocityX = velocity * (float)Math.cos(rad);
		velocityY = velocity * (float)Math.sin(rad);
		return this;
	}

	public HVelocity velocityX(float dx) {
		velocityX = dx;
		return this;
	}

	public float velocityX() {
		return velocityX;
	}

	public HVelocity velocityY(float dy) {
		velocityY = dy;
		return this;
	}

	public float velocityY() {
		return velocityY;
	}

	/**
	 * Sets the velocity so that the point arrives at `goalX`, `goalY` after
	 * `numFrames` frames, with the acceleration it has now. Set `loc()` or
	 * `target()` and the acceleration first.
	 */
	public HVelocity launchTo(float goalX, float goalY, int numFrames) {
		// over n frames the acceleration adds 0 + 1 + ... + (n-1) = n(n-1)/2 steps of itself
		float accelSteps = numFrames*(numFrames-1) / 2f;
		velocityX = (goalX - x() - accelX *accelSteps) / numFrames;
		velocityY = (goalY - y() - accelY *accelSteps) / numFrames;
		return this;
	}

	/** Sets how much the speed changes every frame, and in which direction, in degrees. */
	public HVelocity accel(float acceleration, float deg) {
		return accelRad(acceleration, deg*HConstants.D2R);
	}

	public HVelocity accelRad(float acceleration, float rad) {
		accelX = acceleration * (float)Math.cos(rad);
		accelY = acceleration * (float)Math.sin(rad);
		return this;
	}

	public HVelocity accelX(float ddx) {
		accelX = ddx;
		return this;
	}

	public float accelX() {
		return accelX;
	}

	public HVelocity accelY(float ddy) {
		accelY = ddy;
		return this;
	}

	public float accelY() {
		return accelY;
	}

	// RUN //

	/** Moves the point on by one frame. Call this once a frame, then read it with `x()` and `y()`. */
	@Override
	public void run() {
		if(target != null) {
			target.x(target.x() + velocityX);
			target.y(target.y() + velocityY);
		} else {
			x += velocityX;
			y += velocityY;
		}

		velocityX += accelX;
		velocityY += accelY;
	}

	// READ //

	@Override
	public float x() {
		return (target != null) ? target.x() : x;
	}

	@Override
	public float y() {
		return (target != null) ? target.y() : y;
	}

	@Override
	public float z() {
		return (target != null) ? target.z() : 0;
	}

	// THE OLD WAY //

	@Override
	public void runBehavior(PApplet app) {
		run();
	}

	@Override
	public HVelocity register() {
		return (HVelocity) super.register();
	}

	@Override
	public HVelocity unregister() {
		return (HVelocity) super.unregister();
	}
}
