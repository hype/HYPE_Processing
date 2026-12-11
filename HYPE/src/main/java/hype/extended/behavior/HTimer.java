package hype.extended.behavior;

import hype.H;
import hype.HTrigger;
import hype.HCallback;
import processing.core.PApplet;

/**
 * Goes off at a steady interval.
 *
 *     timer.run();
 *     if (timer.fired()) { ... }
 *
 * `run()` checks the clock; `fired()` is true on the frames the interval
 * has passed. The interval is in milliseconds, or in frames after
 * `useFrames()`. With `numCycles(n)` it goes off n times and then stops:
 * ask `isDone()`, start it again with `reset()`.
 *
 * The old way still works: give it a `callback()` and let `H.drawStage()`
 * run it. Used that way, a timer that has done its cycles removes itself;
 * and `unregister()` also clears the number of cycles, so a timer
 * registered again goes on for ever.
 *
 * The first interval: `new HTimer()` counts it from the first time the
 * timer runs. `new HTimer(interval)` and `new HTimer(interval, cycles)`
 * count it from the start of the sketch, so their first go can come early.
 */
public class HTimer extends HTrigger {
	private int lastInterval, interval, cycleCounter, numCycles;
	private boolean usesFrames;
	private boolean done;

	// CONSTRUCTORS //

	public HTimer() {
		interval = 1000;
		lastInterval = -1;
	}

	public HTimer(int timerInterval) {
		interval = timerInterval;
	}

	public HTimer(int timerInterval, int numberOfCycles) {
		interval = timerInterval;
		numCycles = numberOfCycles;
	}

	// SETTINGS //

	public HTimer interval(int i) {
		interval = i;
		return this;
	}

	public int interval() {
		return interval;
	}

	/** Sets how many times the timer has gone off so far. */
	public HTimer cycleCounter(int cycleIndex) {
		cycleCounter = cycleIndex;
		return this;
	}

	public int cycleCounter() {
		return cycleCounter;
	}

	/** Sets how many times the timer goes off before it stops. 0 means for ever. */
	public HTimer numCycles(int cycles) {
		numCycles = cycles;
		return this;
	}

	public int numCycles() {
		return numCycles;
	}

	public HTimer cycleIndefinitely() {
		numCycles = 0;
		return this;
	}

	public HTimer useMillis() {
		usesFrames = false;
		return this;
	}

	public boolean usesMillis() {
		return !usesFrames;
	}

	public HTimer useFrames() {
		usesFrames = true;
		return this;
	}

	public boolean usesFrames() {
		return usesFrames;
	}

	// RUN //

	/** Checks the clock. Call this once a frame, then ask `fired()`. */
	@Override
	public void run() {
		step(H.app(), false);
	}

	/** True when a timer with `numCycles()` has gone off that many times through `run()`. */
	public boolean isDone() {
		return done;
	}

	/** Starts the timer again from now, with its cycles counted from 0. */
	public HTimer reset() {
		done = false;
		fired = false;
		cycleCounter = 0;
		lastInterval = -1;
		return this;
	}

	private void step(PApplet app, boolean oldWay) {
		fired = false;
		if(done && !oldWay) return;

		int curr = (usesFrames)? app.frameCount : app.millis();

		if(lastInterval < 0) lastInterval = curr;

		if(curr- lastInterval >= interval) {
			lastInterval = curr;
			fired = true;
			callback.run(cycleCounter);

			if(numCycles > 0 && ++cycleCounter >= numCycles) {
				if(oldWay) unregister();
				else done = true;
			}
		}
	}

	// THE OLD WAY //

	@Override
	public void runBehavior(PApplet app) {
		step(app, true);
	}

	@Override
	public HTimer callback(HCallback cb) {
		return (HTimer) super.callback(cb);
	}

	@Override
	public HTimer register() {
		return (HTimer) super.register();
	}

	@Override
	public HTimer unregister() {
		numCycles = 0;
		lastInterval = -1;
		return (HTimer) super.unregister();
	}
}
