package hype.extended.behavior;

import hype.H;
import hype.HTrigger;
import hype.HCallback;
import processing.core.PApplet;

/**
 * Goes off at random.
 *
 *     trigger.run();
 *     if (trigger.fired()) { ... }
 *
 * `run()` rolls the dice; `fired()` is true on the frames it came up.
 * `chance()` is a share between 0 and 1: 0.1 goes off on about one frame
 * in ten, 1 on every frame.
 *
 * The old way still works: give it a `callback()` and let `H.drawStage()`
 * run it.
 */
public class HRandomTrigger extends HTrigger {
	private float chance;

	// CONSTRUCTORS //

	public HRandomTrigger() {}

	public HRandomTrigger(float chance) {
		this.chance = chance;
	}

	// SETTINGS //

	public HRandomTrigger chance(float f) {
		chance = f;
		return this;
	}

	public float chance() {
		return chance;
	}

	// RUN //

	/** Rolls the dice. Call this once a frame, then ask `fired()`. */
	@Override
	public void run() {
		step(H.app());
	}

	private void step(PApplet app) {
		fired = (app.random(1) <= chance);
		if(fired) callback.run(null);
	}

	// THE OLD WAY //

	@Override
	public void runBehavior(PApplet app) {
		step(app);
	}

	@Override
	public HRandomTrigger callback(HCallback cb) {
		return (HRandomTrigger) super.callback(cb);
	}
}
