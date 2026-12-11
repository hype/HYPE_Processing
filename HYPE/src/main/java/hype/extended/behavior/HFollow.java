package hype.extended.behavior;

import hype.H;
import hype.HBehavior;
import hype.HMouse;
import hype.interfaces.HLocatable;
import hype.interfaces.HPosition;
import processing.core.PApplet;

/**
 * A point that chases a goal: the mouse, unless told otherwise.
 *
 *     follow.run();
 *     d1.loc( follow.x(), follow.y() ).draw(this.g);
 *
 * `run()` moves the point one step towards the goal and needs no target.
 * Say where it starts with `loc(x, y)` and read where it is with `x()`,
 * `y()`, `z()`. `ease()` is how fast it closes in; `spring()` is how much
 * it overshoots and bounces back.
 *
 * When the goal is the mouse, nothing moves until the mouse has moved for
 * the first time, so the point does not rush to the corner (0,0) when the
 * sketch starts.
 *
 * Given a `target()`, it moves that object instead of its own point, and
 * `x()`, `y()`, `z()` report where the object is. That is also the old
 * way: `H.drawStage()` then runs it.
 */
public class HFollow extends HBehavior implements HPosition {
	private float ease, spring, dx, dy, dz;
	private float x, y, z;       // its own point, used while there is no target
	private HLocatable goal;     // null means the mouse, looked up when first needed
	private HLocatable follower;

	private boolean usesMouse;

	// CONSTRUCTORS //

	public HFollow() {
		this(1);
	}

	public HFollow(float ease) {
		this(ease,0);
	}

	public HFollow(float ease, float spring) {
		this(ease, spring, null);
	}

	/** @param goal  What to chase. `null` means the mouse. */
	public HFollow(float ease, float spring, HLocatable goal) {
		this.ease = ease;
		this.spring = spring;
		goal(goal);
	}

	// SETTINGS //

	public HFollow ease(float f) {
		ease = f;
		return this;
	}

	public float ease() {
		return ease;
	}

	public HFollow spring(float f) {
		spring = f;
		return this;
	}

	public float spring() {
		return spring;
	}

	/** Sets what to chase: an HVector, a drawable, anything with a location. `null` means the mouse. */
	public HFollow goal(HLocatable g) {
		goal = g;
		usesMouse = (g == null || g instanceof HMouse);
		return this;
	}

	public HLocatable goal() {
		return (goal == null) ? H.mouse() : goal;
	}

	public HFollow followMouse() {
		return goal(null);
	}

	/** Sets where the point starts. Not needed when there is a target. */
	public HFollow loc(float x, float y) {
		return loc(x, y, 0);
	}

	public HFollow loc(float x, float y, float z) {
		this.x = x;
		this.y = y;
		this.z = z;
		return this;
	}

	/** Gives it an object to move, and registers it for the old way. */
	public HFollow target(HLocatable f) {
		if(f == null) unregister();
		else register();

		follower = f;
		return this;
	}

	public HLocatable target() {
		return follower;
	}

	// RUN //

	/** Moves one step towards the goal. Call this once a frame, then read `x()`, `y()`, `z()`. */
	@Override
	public void run() {
		if(usesMouse) {
			// nothing else keeps the mouse up to date when the sketch draws for itself
			H.mouse().update();
			if(! H.mouse().started()) return;
		}

		step();
	}

	private void step() {
		HLocatable g = goal();

		if(follower != null) {
			dx = dx*spring + (g.x()-follower.x()) * ease;
			dy = dy*spring + (g.y()-follower.y()) * ease;
			dz = dz*spring + (g.z()-follower.z()) * ease;

			follower.x(follower.x() + dx);
			follower.y(follower.y() + dy);
			follower.z(follower.z() + dz);
		} else {
			dx = dx*spring + (g.x()-x) * ease;
			dy = dy*spring + (g.y()-y) * ease;
			dz = dz*spring + (g.z()-z) * ease;

			x += dx;
			y += dy;
			z += dz;
		}
	}

	// READ //

	@Override
	public float x() {
		return (follower != null) ? follower.x() : x;
	}

	@Override
	public float y() {
		return (follower != null) ? follower.y() : y;
	}

	@Override
	public float z() {
		return (follower != null) ? follower.z() : z;
	}

	// THE OLD WAY //

	@Override
	public void runBehavior(PApplet app) {
		if(follower==null || (usesMouse == true && ! H.mouse().started())) return;

		step();
	}

	@Override
	public HFollow register() {
		return (HFollow) super.register();
	}

	@Override
	public HFollow unregister() {
		return (HFollow) super.unregister();
	}
}
