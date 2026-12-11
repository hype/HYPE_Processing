/*
 * HYPE_Processing
 * https://www.hypeframework.io/ & https://github.com/hype/HYPE_Processing
 * 
 * Copyright (c) 2013 Joshua Davis & James Cruz
 * 
 * HOrbiter3D
 * by Benjamin Fox / twitter.com/tracerstar / github.com/tracerstar
 * 
 * Distributed under the BSD License. See LICENSE.txt for details.
 * 
 * All rights reserved.
 */

package hype.extended.behavior;

import hype.HBehavior;
import hype.HDrawable;
import hype.interfaces.HPosition;
import processing.core.PApplet;
import processing.core.PVector;
import static processing.core.PApplet.cos;
import static processing.core.PApplet.radians;
import static processing.core.PApplet.sin;

/**
 * A point that travels over the surface of a sphere.
 *
 *     orb.run();
 *     d1.loc( orb.x(), orb.y(), orb.z() ).draw(this.g);
 *
 * `run()` moves the point on by `ySpeed()` and `zSpeed()` and needs no
 * target. Read where it is with `x()`, `y()`, `z()`. `getNextPoint()` only
 * looks: it returns where the next `run()` will put the point, without
 * moving it. Give it a `parent()` and it orbits that orbiter's point.
 *
 * The old way still works: give it a `target()` and let `H.drawStage()`
 * run it.
 */
public class HOrbiter3D extends HBehavior implements HPosition {

	private HDrawable target;

	private float radius, ySpeed, zSpeed;
	private float yAngle = 0;
	private float zAngle = 0;

	private float startX, startY, startZ;
	private float targetX, targetY, targetZ;
	private float s, t;

	private HOrbiter3D orbit = null;

	public HOrbiter3D() {
		startX = 0;
		startY = 0;
		startZ = 0;
		radius = 250;
		ySpeed = 0;
		zSpeed = 1;
		register();
	}

	public HOrbiter3D(float x, float y, float z) {
		startX = x;
		startY = y;
		startZ = z;
		radius = 250;
		ySpeed = 0;
		zSpeed = 1;
		register();
	}

	public HOrbiter3D target(HDrawable d) {
		target = d;
		return this;
	}
	
	public HDrawable target() {
		return target;
	}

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
		return targetZ;
	}

	//set and get parent HOrbiter3D
	public HOrbiter3D parent(HOrbiter3D h) {
		orbit = h;
		return this;
	}

	public HOrbiter3D parent() {
		return orbit;
	}


	//set and get start x, y and z
	public HOrbiter3D startX(float f) {
		startX = f;
		return this;
	}

	public HOrbiter3D startY(float f) {
		startY = f;
		return this;
	}

	public HOrbiter3D startZ(float f) {
		startZ = f;
		return this;
	}	
	
	public float startX() {
		return startX;
	}
	public float startY() {
		return startY;
	}
	public float startZ() {
		return startZ;
	}

	//set and get speed for Y and Z angles
	public HOrbiter3D ySpeed(float f) {
		ySpeed = f;
		return this;
	}

	public HOrbiter3D zSpeed(float f) {
		zSpeed = f;
		return this;
	}
	
	public float ySpeed() {
		return ySpeed;
	}
	public float zSpeed() {
		return zSpeed;
	}

	//set and get start angles for Y and Z
	public HOrbiter3D yAngle(float f) {
		yAngle = f;
		return this;
	}

	public HOrbiter3D zAngle(float f) {
		zAngle = f;
		return this;
	}
	
	public float yAngle() {
		return yAngle;
	}
	public float zAngle() {
		return zAngle;
	}

	//set and get radius
	public HOrbiter3D radius(float f) {
		radius = f;
		return this;
	}
	
	public float radius() {
		return radius;
	}

	public PVector getNextPoint() {

		PVector nextStart = new PVector(startX,startY,startZ);

		if (orbit != null) {
			nextStart = orbit.getNextPoint();
		}

		s = radians(yAngle + ySpeed);
		t = radians(zAngle + zSpeed);

		PVector nextPoint = new PVector();

		nextPoint.x = radius * cos(s) * sin(t) + nextStart.x;
		nextPoint.y = radius * sin(s) * sin(t) + nextStart.y;
		nextPoint.z = radius * cos(t) + nextStart.z;

		return nextPoint;
	}

	/** Moves the point on by one frame. Call this once a frame, then read it with `x()`, `y()`, `z()`. */
	@Override
	public void run() {

		if (orbit != null) {
			orbit.run();
			startX = orbit.x();
			startY = orbit.y();
			startZ = orbit.z();
		}

		s = radians(yAngle);
		t = radians(zAngle);

		targetX = radius * cos(s) * sin(t) + startX;
		targetY = radius * sin(s) * sin(t) + startY;
		targetZ = radius * cos(t) + startZ;

		yAngle += ySpeed;
		zAngle += zSpeed;

	}
	
	@Override
	public void runBehavior(PApplet app) {
		if(target ==null) return;

		run();

		target.x(targetX);
		target.y(targetY);
		target.z(targetZ);

	}
	
	@Override
	public HOrbiter3D register() {
		return (HOrbiter3D) super.register();
	}
	
	@Override
	public HOrbiter3D unregister() {
		return (HOrbiter3D) super.unregister();
	}
}
