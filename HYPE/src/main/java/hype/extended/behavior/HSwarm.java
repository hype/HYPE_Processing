package hype.extended.behavior;

import hype.H;
import hype.HBehavior;
import hype.HMath;
import hype.HVector;
import hype.HLinkedHashSet;
import hype.interfaces.HDirectable;
import hype.interfaces.HLocatable;
import hype.interfaces.HConstants;

import java.util.Iterator;

import processing.core.PApplet;

/**
 * Objects that steer towards a goal, each turning a little at a time and
 * twitching as it goes.
 *
 *     swarm.run();
 *     for (int i = 0; i < numAssets; ++i) d[i].draw(this.g);
 *
 * Hand it the objects with `addTarget(d)` and one or more goals with
 * `addGoal(x, y)`; `run()` turns and moves every object towards the goal
 * nearest to it. With no goal they head for `idleGoal()`.
 *
 * Two things to know:
 *
 * - `run()` also sets each object's z to the z of its goal. Set your own z
 *   after `run()`, not before.
 * - The twitch depends on an object's place in the list of targets, so
 *   several swarms with one target each all twitch the same way.
 *
 * The old way still works: `H.drawStage()` runs it once it has a target.
 */
public class HSwarm extends HBehavior {
	private HLinkedHashSet<HLocatable> goals;
	private HLinkedHashSet<HDirectable> targets;
	private float speed, turnEase, twitchRad, idleGoalX, idleGoalY;

	public HSwarm() {
		speed = 1;
		turnEase = 1;
		twitchRad = 0;
		goals = new HLinkedHashSet<HLocatable>();
		targets = new HLinkedHashSet<HDirectable>();
	}

	public HSwarm addTarget(HDirectable t) {
		if(targets.size() <= 0) register();
		targets.add(t);
		return this;
	}

	public HSwarm removeTarget(HDirectable t) {
		targets.remove(t);
		if(targets.size() <= 0) unregister();
		return this;
	}

	public HLinkedHashSet<HDirectable> targets() {
		return targets;
	}

	public HSwarm addGoal(HLocatable g) {
		goals.add(g);
		return this;
	}

	public HSwarm addGoal(float x, float y) {
		return addGoal(new HVector(x,y));
	}

	public HSwarm addGoal(float x, float y, float z) {
		return addGoal(new HVector(x,y,z));
	}

	public HSwarm removeGoal(HLocatable g) {
		goals.remove(g);
		return this;
	}

	public HLinkedHashSet<HLocatable> goals() {
		return goals;
	}

	public HSwarm idleGoal(float x, float y) {
		idleGoalX = x;
		idleGoalY = y;
		return this;
	}

	public float idleGoalX() {
		return idleGoalX;
	}

	public float idleGoalY() {
		return idleGoalY;
	}

	public HSwarm speed(float s) {
		speed = s;
		return this;
	}

	public float speed() {
		return speed;
	}

	public HSwarm turnEase(float e) {
		turnEase = e;
		return this;
	}

	public float turnEase() {
		return turnEase;
	}

	public HSwarm twitch(float deg) {
		twitchRad = deg * HConstants.D2R;
		return this;
	}

	public HSwarm twitchRad(float rad) {
		twitchRad = rad;
		return this;
	}

	public float twitch() {
		return twitchRad * HConstants.R2D;
	}

	public float twitchRad() {
		return twitchRad;
	}

	private HLocatable getGoal(HDirectable target, PApplet app) {
		HLocatable goal = null;
		float nearestDist = -1;

		for(HLocatable h : goals) {
			float dist = HMath.dist(target.x(), target.y(), h.x(), h.y());
			if(nearestDist<0 || dist<nearestDist) {
				nearestDist = dist;
				goal = h;
			}
		}
		return goal;
	}

	/**
	 * Moves every target one step towards its nearest goal. Call this once
	 * a frame, then draw the targets yourself:
	 *
	 *     swarm.run();
	 *     d.draw(this.g);
	 *
	 * Each target is turned towards the goal, twitched a little by noise,
	 * and moved forward by `speed()`. Its z is set to the z of the goal.
	 */
	@Override
	public void run() {
		PApplet app = H.app();
		int numTargets = targets.size();
		Iterator<HDirectable> it = targets.iterator();
		for(int i=0; i<numTargets; ++i) {
			HDirectable target = it.next();

			float rot = target.rotationRad();
			float tx = target.x();
			float ty = target.y();

			float goalx = idleGoalX;
			float goaly = idleGoalY;
			float goalz = 0;
			HLocatable goal = getGoal(target, app);
			if(goal != null) {
				goalx = goal.x();
				goaly = goal.y();
				goalz = goal.z();
			}

			// Get rotation that points towards the goal, plus easing
			float tmp = HMath.xAxisAngle(tx,ty, goalx,goaly) - rot;
			float dRot = turnEase * (float)
				Math.atan2( Math.sin(tmp), Math.cos(tmp) );
			rot += dRot;

			// Add some random twitching to the rotation via perlin noise
			float noise = app.noise(i*numTargets + app.frameCount/8f);
			rot += HMath.map(noise, 0,1, -twitchRad, twitchRad);

			// Apply the rotation and move to the direction of its rotation
			target.rotationRad(rot);
			target.x(target.x() + (float)Math.cos(rot)* speed);
			target.y(target.y() + (float)Math.sin(rot)* speed);
			target.z(goalz);
		}
	}

	@Override
	public void runBehavior(PApplet app) {
		run();
	}

	@Override
	public HSwarm register() {
		return (HSwarm) super.register();
	}

	@Override
	public HSwarm unregister() {
		return (HSwarm) super.unregister();
	}
}
