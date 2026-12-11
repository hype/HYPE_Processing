/*
 * 
 * Copyright (c) 2013 Joshua Davis & James Cruz
 * 
 * HOrbiter
 * by Benjamin Fox / twitter.com/tracerstar / github.com/tracerstar
 * 
 * Distributed under the BSD License. See LICENSE.txt for details.
 * 
 * All rights reserved.
 */

package hype.extended.behavior;

import hype.H;
import hype.HBehavior;
import hype.HDrawable;
import hype.interfaces.HPosition;
import processing.core.PApplet;

import static processing.core.PApplet.cos;
import static processing.core.PApplet.radians;
import static processing.core.PApplet.sin;

/**
 * A point that travels round a circle. The flat twin of HOrbiter3D.
 *
 *     orb.run();
 *     d1.loc( orb.x(), orb.y() ).draw(this.g);
 *
 * `run()` moves the point on by `speed()` degrees and needs no target.
 * Read where it is with `x()` and `y()`; `z()` is always 0. Give it a
 * `parent()` and it circles that orbiter's point. A child runs its parent
 * when the parent has not run yet this frame, so a parent can be run by
 * the sketch, by one child, or by many children, and still moves once.
 *
 * The old way still works: give it a `target()` and let `H.drawStage()`
 * run it. With `rotateTarget(true)` the target is also turned to the angle
 * it sits at on the circle.
 */
public class HOrbiter extends HBehavior implements HPosition {
	private HDrawable target;
	private float startX, startY;
	private float targetX = 0;
	private float targetY = 0;
	private float radius;
	private float speed;
	private boolean rotateTarget = false;
	private float targetRotation = 0;
	private float currentAngle = 0;
	private HOrbiter orbit = null;
	private int lastRunFrame = -1;

	// CONSTRUCTORS //

	public HOrbiter() {
		this(0, 0);
	}

	/** @param x, y  The center of the circle. */
	public HOrbiter(float x, float y) {
		startX = x;
		startY = y;
		radius = 100;
		speed = 1;
		register();
	}

	// SETTINGS //

	/** Makes this orbiter circle the point of another orbiter. */
	public HOrbiter parent(HOrbiter h) {
		orbit = h;
		return this;
	}

	public HOrbiter parent() {
		return orbit;
	}

	public HOrbiter target(HDrawable d) {
		target = d;
		return this;
	}

	public HDrawable target() {
		return target;
	}

	public HOrbiter startX(float f) {
		startX = f;
		return this;
	}

	public float startX() {
		return startX;
	}

	public HOrbiter startY(float f) {
		startY = f;
		return this;
	}

	public float startY() {
		return startY;
	}

	/** Same as `currentAngle(f)`. */
	public HOrbiter startAngle(float f) {
		return currentAngle(f);
	}

	/** Sets where on the circle the point is, in degrees. */
	public HOrbiter currentAngle(float f) {
		currentAngle = f;
		targetRotation = f;
		return this;
	}

	public float currentAngle() {
		return currentAngle;
	}

	/** How many degrees the point moves round the circle each frame. */
	public HOrbiter speed(float f) {
		speed = f;
		return this;
	}

	public float speed() {
		return speed;
	}

	public HOrbiter radius(float f) {
		radius = f;
		return this;
	}

	public float radius() {
		return radius;
	}

	public HOrbiter rotateTarget(boolean b) {
		rotateTarget = b;
		return this;
	}

	public boolean rotateTarget() {
		return rotateTarget;
	}

	// RUN //

	/** Moves the point on by one frame. Call this once a frame, then read it with `x()` and `y()`. */
	@Override
	public void run() {
		if (orbit != null) {
			if (orbit.lastRunFrame != H.app().frameCount) orbit.run();
			startX = orbit.x();
			startY = orbit.y();
		}

		targetX = cos(radians(currentAngle)) * radius + startX;
		targetY = sin(radians(currentAngle)) * radius + startY;

		currentAngle += speed;
		lastRunFrame = H.app().frameCount;
	}

	// READ //

	@Override
	public float x() {
		return targetX;
	}

	@Override
	public float y() {
		return targetY;
	}

	@Override
	public float z() {
		return 0;
	}

	// THE OLD WAY //

	@Override
	public void runBehavior(PApplet app) {
		if(target==null) return;

		run();

		target.x(targetX);
		target.y(targetY);

		if (rotateTarget == true) {
			target.rotationZ(targetRotation);
			targetRotation = currentAngle;
		}
	}

	@Override
	public HOrbiter register() {
		return (HOrbiter) super.register();
	}

	@Override
	public HOrbiter unregister() {
		return (HOrbiter) super.unregister();
	}
}
